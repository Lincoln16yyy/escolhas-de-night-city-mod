#!/usr/bin/env python3
"""Analyze reachable facts/items/rewards/journal per choice option in a scene graph."""
import json, sys, re
import argparse
from collections import defaultdict
from pathlib import Path

def load(path):
    d=json.load(open(path))
    g=d["Data"]["RootChunk"]["sceneGraph"]["Data"]["graph"]
    return {it["Data"].get("nodeId",{}).get("id"):it["Data"] for it in g}

SET_TYPES={"questSetVar_NodeType","questSetVarNodeDefinition"}
ITEM_TYPES={"questAddItem_NodeType","questItemManagerNodeDefinition","questItemNodeDefinition","questGiveItem_NodeType"}

def walk_sets(o, facts, items, rewards, journal, nodes):
    if isinstance(o,dict):
        t=o.get("$type","")
        if t in SET_TYPES and "factName" in o:
            facts.append((o.get("factName"), o.get("value")))
        if t in ITEM_TYPES:
            items.append(json.dumps(o,ensure_ascii=False)[:300])
        if "questReward" in t or (t.startswith("quest") and "reward" in t.lower()):
            pass
        for k,v in o.items():
            if k in ("reward","rewardName") and isinstance(v,str):
                rewards.append(v)
            walk_sets(v,facts,items,rewards,journal,nodes)
    elif isinstance(o,list):
        for v in o: walk_sets(v,facts,items,rewards,journal,nodes)

def collect(start, by):
    facts=[];items=[];rewards=[];journal=[];seen=set();stack=[start];nodes=0
    while stack:
        nid=stack.pop()
        if nid in seen: continue
        seen.add(nid); nodes+=1
        n=by.get(nid)
        if not n: continue
        # Do not attribute actions beyond a later player decision to the
        # current reply. Those outcomes belong to the next menu's choices.
        if n.get("$type") == "scnChoiceNode": continue
        walk_sets(n,facts,items,rewards,journal,seen)
        # reward node types
        qt=n.get("questNode",{}).get("Data",{}) if isinstance(n.get("questNode"),dict) else {}
        s=json.dumps(n,ensure_ascii=False)
        for m in re.finditer(r'"questReward"\s*:\s*"([^"]+)"',s):
            rewards.append(m.group(1))
        for m in re.finditer(r'"(?:journalEntry|realPath)"\s*:\s*"([^"]+)"',s):
            journal.append(m.group(1))
        outs=n.get("outputSockets") or []
        for so in outs:
            for dd in so.get("destinations") or []:
                stack.append(dd.get("nodeId",{}).get("id"))
        # scnQuestNode nests outputs in the same node
        for dd in (n.get("outputSockets") or []):
            pass
    return facts,items,rewards,journal,nodes

def starts_for(n, opts):
    socks=n.get("outputSockets") or []
    res=[]
    for i,_ in enumerate(opts):
        starts=[]
        for s in socks:
            if s.get("stamp",{}).get("ordinal")==i:
                for dd in s.get("destinations") or []:
                    starts.append(dd.get("nodeId",{}).get("id"))
        res.append(starts)
    return res

def analyze(path,node):
    by=load(path); n=by.get(node)
    if not n: return None
    opts=n.get("options") or []
    st=starts_for(n,opts)
    out=[]
    for i,o in enumerate(opts):
        od=o.get("Data",o)
        starts=st[i]
        if not starts:
            for s in od.get("outputSockets") or []:
                for dd in s.get("destinations") or []:
                    starts.append(dd.get("nodeId",{}).get("id"))
        facts=[];items=[];rewards=[];journal=[];nn=0
        for s in starts:
            f,it,r,j,k=collect(s,by)
            facts+=f;items+=it;rewards+=r;journal+=j;nn+=k
        out.append(dict(start=starts,nodes=nn,facts=sorted(set(facts)),items=sorted(set(items)),
                        rewards=sorted(set(rewards)),journal=sorted(set(journal))))
    return out

def read_fact_readers(path):
    by_fact=defaultdict(set)
    if not path or not path.exists(): return by_fact
    for line in path.read_text(encoding="utf-8").splitlines():
        source,sep,fact=line.rpartition(":")
        if sep and fact:
            by_fact[fact].add(source.rsplit("/",1)[-1])
    return by_fact

def main():
    parser=argparse.ArgumentParser(description=__doc__)
    parser.add_argument("scene")
    parser.add_argument("group",type=int)
    parser.add_argument("--json",action="store_true",help="print a structured summary")
    parser.add_argument("--readers",help="fact-readers.tsv for cross-phase references")
    args=parser.parse_args()
    path,node=args.scene,args.group
    res=analyze(path,node)
    if not res: print("no node"); return
    if args.json:
        readers=read_fact_readers(Path(args.readers) if args.readers else None)
        common=set.intersection(*(set(r["facts"]) for r in res)) if res else set()
        for i,r in enumerate(res):
            exclusive=[f for f in r["facts"] if f not in common]
            r["fatos_exclusivos"]=[{"fato":f[0],"valor":f[1],
                                     "leitores":sorted(readers[f[0]])} for f in exclusive]
            r["sinais_de_impacto"]=[label for label,pattern in (
                ("falha/encerramento",r"(?:^|_)(?:fail|failed|bust|end)(?:_|$)"),
                ("morte",r"(?:^|_)(?:dead|killed|kill)(?:_|$)"),
                ("combate",r"(?:^|_)(?:combat|hostile|fight)(?:_|$)"),
            ) if any(re.search(pattern,f[0],re.I) for f in exclusive)]
        print(json.dumps({"scene":path,"group":node,"options":res},ensure_ascii=False,indent=2))
        return
    for i,r in enumerate(res):
        print(f"--- option {i} starts={r['start']} nodes={r['nodes']} ---")
        for f in r["facts"]: print("  set:",f[0],"=",f[1])
        for x in r["rewards"]: print("  reward:",x)
        for x in r["journal"]: print("  journal:",x)
        for x in r["items"]: print("  item:",x[:160])
    if len(res)>=2:
        fs=[set(r["facts"]) for r in res]
        common=set.intersection(*fs) if fs else set()
        for i,f in enumerate(fs):
            d=sorted(f-common)
            if d: print(f"  only{i}:",d)

if __name__=="__main__":
    main()

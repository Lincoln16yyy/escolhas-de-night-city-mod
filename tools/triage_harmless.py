#!/usr/bin/env python3
"""Check each choice socket before closing families with presentation-only actions."""
import argparse
import csv
import hashlib
import json
import re
import subprocess
from pathlib import Path
from collections import defaultdict
from functools import lru_cache
from classify_all import unwrap,objects,root
def read_csv(path):
    with open(path, newline='') as stream:
        return list(csv.DictReader(stream))


def key(row):
    return row['tipo'], row['arquivo'], str(row['grupo'])


def signals(option):
    result = set()
    for action in option.get('acoes', []):
        kind = action['tipo']
        data = unwrap(action['dados'])
        if kind == 'fato' and (fact := data.get('factName')):
            result.add(('fato', fact))
        elif kind == 'diario':
            path = unwrap(data.get('path')).get('realPath')
            if path and not path.startswith('contacts/'):
                result.add(('objetivo', path))
        elif kind == 'recompensa':
            result.update(('recompensa', reward) for reward in data.get('rewards', [])
                          if isinstance(reward, str))
        elif kind == 'item':
            for node in objects(data):
                item = node.get('itemID') or node.get('itemTDBID') or node.get('itemId')
                if isinstance(item, str) and item.startswith('Items.'):
                    operation = node.get('operationType') or node.get('nodeType') or data.get('$type', 'item')
                    result.add((str(operation), item))
    return result


def fid(row):
    options = [signals(option) for option in row['opcoes']]
    difference = set.union(*options) - set.intersection(*options) if options else set()
    if not difference:
        target = row['arquivo'] if row['tipo'] == 'cena' else str(row['grupo'])
        difference = {('continuação sem ação diferenciada', target)}
    serialized = json.dumps(tuple(sorted(difference)), ensure_ascii=False)
    return hashlib.sha256(serialized.encode()).hexdigest()[:12]


PRESENTATION_SECTIONS = {'scnSectionNode', 'scnRewindableSectionNode'}
ROUTING_NODES = {'scnHubNode'}
SAFE_OPTION_CONDITIONS = {'questFactsDBCondition', 'questTriggerCondition',
                          'questStatsCondition', 'questSystemCondition'}
VENDOR_FLAG = re.compile(r'^[a-z0-9_]+_(?:met(?:_0[12])?|service|used|use|wardrobe|fluff)$')


class Verifier:
    def __init__(self, exports, phases, policy):
        self.exports = exports
        self.phases = phases
        self.events = set(policy['eventos_de_apresentacao'])
        self.interfaces = policy['interfaces']

    @lru_cache(maxsize=4)
    def graph(self, scene):
        data = root((self.exports / scene).read_bytes())
        return {node['nodeId']['id']: node for entry in unwrap(data['sceneGraph'])['graph']
                if 'nodeId' in (node := unwrap(entry))}

    @lru_cache(maxsize=None)
    def local_vendor_fact(self, scene, fact):
        query = json.dumps(fact, ensure_ascii=False)
        result = subprocess.run(
            ['rg', '-l', '-F', '--glob', '*.json', '--', query,
             str(self.exports / 'scenes'), str(self.phases)],
            capture_output=True, text=True, check=False,
        )
        if result.returncode not in (0, 1):
            raise RuntimeError(result.stderr)
        clean = re.sub(r'/versions/[^/]+/', '/', scene)
        return bool(result.stdout) and all(
            path.is_relative_to(self.exports) and
            re.sub(r'/versions/[^/]+/', '/', str(path.relative_to(self.exports))) == clean
            for path in map(Path, result.stdout.splitlines())
        )

    def action(self, scene, node):
        kind = node['$type']
        if kind in PRESENTATION_SECTIONS:
            if not node.get('isFocusClue') and all(
                unwrap(event).get('$type') in self.events or
                unwrap(event).get('$type') == 'scneventsSocket' and
                isinstance(unwrap(event).get('osockStamp'), dict)
                for event in node.get('events', ())
            ):
                return 'apresentação'
        if kind in ROUTING_NODES:
            return 'roteamento'
        if kind != 'scnQuestNode':
            return None
        quest = unwrap(node.get('questNode'))
        action = unwrap(quest.get('type')) if isinstance(quest.get('type'), dict) else {}
        subtype = action.get('$type')
        if quest.get('$type') == 'questUIManagerNodeDefinition':
            if subtype == self.interfaces['painel_de_compras']:
                return 'painel de compras'
            if subtype == 'questSwitchToScenario_NodeType':
                target = action.get('startScenarioName', {}).get('$value')
                return {self.interfaces['guarda_roupa']: 'guarda-roupa',
                        self.interfaces['personalizacao']: 'personalização'}.get(target)
        if quest.get('$type') == 'questUseWorkspotNodeDefinition' and '/vendors/' in scene:
            params = unwrap(quest.get('paramsV1'))
            override = params.get('itemOverride', {})
            if not override.get('itemOverrides') and not override.get('propOverrides'):
                return 'animação de atendimento'
        if quest.get('$type') == 'questPauseConditionNodeDefinition':
            cond = unwrap(quest.get('condition'))
            check = unwrap(cond.get('type')) if isinstance(cond.get('type'), dict) else {}
            depot = check.get('sceneFile', {}).get('DepotPath', {}).get('$value', '')
            if check.get('$type') == 'questSectionNode_ConditionType' and check.get('type') == 'IsOutside':
                if str(depot).rsplit(chr(92), 1)[-1] + '.json' == Path(scene).name:
                    return 'espera da apresentação'
        if quest.get('$type') == 'questConditionNodeDefinition':
            condition = unwrap(quest.get('condition'))
            if condition.get('$type') == 'questFactsDBCondition':
                return 'leitura de condição'
        if subtype == 'questSetVar_NodeType':
            fact = action.get('factName', '')
            if '/vendors/' in scene and VENDOR_FLAG.fullmatch(fact) and self.local_vendor_fact(scene, fact):
                return 'marcador local de atendimento'
        return None

    def group(self, row):
        if row['tipo'] != 'cena':
            return None
        scene = row['arquivo']
        group = int(row['grupo'])
        try:
            nodes = self.graph(scene)
            choice = nodes[group]
        except (KeyError, FileNotFoundError):
            return None
        if any(choice.get(field) is not None for field in ('timedParams', 'timedSectionCondition')):
            return None
        options = choice.get('options', [])
        if len(options) < 2 or [o.get('screenplay_option_id') for o in row['opcoes']] != [
            o['screenplayOptionId']['id'] for o in options
        ]:
            return None
        for option in options:
            if option.get('timedParams') is not None or option.get('gameplayAction', {}).get('$value') != '0':
                return None
            for field, condition in option.items():
                if field.endswith('Condition') and condition:
                    if field == 'timedCondition' or unwrap(condition).get('$type') not in SAFE_OPTION_CONDITIONS:
                        return None
                    if 'Payment' in json.dumps(condition):
                        return None

        # Retain the whole destination, including the input socket, at a shared boundary.
        active = set()
        @lru_cache(maxsize=None)
        def walk(destination):
            data = json.loads(destination)
            node_id = data['nodeId']['id']
            if node_id not in nodes or node_id in active:
                return None
            if node_id == group:
                return frozenset({'retorno'}), frozenset()
            node = nodes[node_id]
            action = self.action(scene, node)
            if action is None:
                return frozenset({destination}), frozenset()
            outgoing = [d for socket in node.get('outputSockets', []) for d in socket['destinations']]
            if not outgoing:
                # Disconnected presentation nodes do not prove a valid continuation.
                if node.get('$type') == 'scnQuestNode':
                    # Quest actions on parallel outputs may end without a continuation.
                    return frozenset(), frozenset({action})
                return None
            active.add(node_id)
            branches = [walk(json.dumps(d, sort_keys=True)) for d in outgoing]
            active.remove(node_id)
            if None in branches:
                return None
            return (frozenset().union(*(signal for signal, _ in branches)),
                    frozenset({action}).union(*(effects for _, effects in branches)))

        outcomes = []
        for socket in choice['outputSockets'][:len(options)]:
            branches = [walk(json.dumps(d, sort_keys=True)) for d in socket['destinations']]
            if not branches or None in branches:
                return None
            outcomes.append((frozenset().union(*(b[0] for b in branches)),
                             frozenset().union(*(b[1] for b in branches))))
        if len(outcomes) != len(options) or any(not end for end, _ in outcomes):
            return None
        allowed_exits = frozenset().union(*(end for end, _ in outcomes))
        for socket in choice['outputSockets'][len(options):]:
            for destination in socket['destinations']:
                extra = walk(json.dumps(destination, sort_keys=True))
                if extra is None or not extra[0].issubset(allowed_exits):
                    return None
        stops = [end for end, _ in outcomes]
        actions = frozenset().union(*(effects for _, effects in outcomes))
        if not actions:
            return None
        if all(end == {'retorno'} for end in stops):
            return 'retorno ao mesmo menu', sorted(actions)
        advances = [i for i, end in enumerate(stops) if end != {'retorno'}]
        targets = {stops[i] for i in advances}
        if len(targets) != 1 or len(next(iter(targets))) != 1:
            return None
        if any(end == {'retorno'} for end in stops):
            if 'marcador local de atendimento' in actions:
                return None  # A fact write could alter the remaining options.
            if all(any(value for field, value in options[i].items() if field.endswith('Condition'))
                   for i in advances):
                return None
        target = json.loads(next(iter(next(iter(targets)))))['nodeId']['id']
        return f'continuação comum no nó {target}', sorted(actions)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--classification', required=True, type=Path)
    parser.add_argument('--exports', required=True, type=Path)
    parser.add_argument('--phases', required=True, type=Path)
    args = parser.parse_args()
    families = read_csv('familias.csv')
    backlog = read_csv('pendentes.csv')
    open_groups = {key(row) for row in backlog if row['prioridade'].isdigit()}
    pending = {row['familia_id']: int(row['grupos']) for row in families if row['estado'] == 'aguardando'}
    rows = defaultdict(list)
    with args.classification.open() as records:
        for line in records:
            row = json.loads(line)
            if key(row) in open_groups and (family := fid(row)) in pending:
                rows[family].append(row)
    verify = Verifier(args.exports, args.phases, json.loads(Path('acoes-inofensivas.json').read_text()))
    for family, groups in rows.items():
        if len(groups) != pending[family]:
            continue
        evidence = [verify.group(row) for row in groups]
        if all(evidence):
            print(json.dumps({'familia': family, 'grupos': [
                {'arquivo': row['arquivo'], 'grupo': row['grupo'], 'prova': proof}
                for row, proof in zip(groups, evidence)
            ]}, ensure_ascii=False), flush=True)


if __name__ == '__main__':
    main()

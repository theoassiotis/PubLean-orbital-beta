"""Check the orbital beta source snapshot without invoking Lean or Lake."""
from pathlib import Path
import argparse
import hashlib
import json
import re
import sys
import tomllib
from lean_lex import spans, token_hash, self_test

ROOT = Path(__file__).resolve().parents[1]
AXIOMS = {'propext', 'Classical.choice', 'Quot.sound'}
TARGETS = {'OrbitalBetaComparator.' + n for n in ('theorem113', 'theorem116', 'theorem36', 'mainResults')}


def require(condition, message):
    if not condition:
        raise SystemExit(str(message))


def load(path):
    return json.loads((ROOT / path).read_text())


def payload():
    for path in ROOT.rglob('*'):
        rel = path.relative_to(ROOT)
        if any(part in {'.lake', '.git', '__pycache__'} for part in rel.parts):
            continue
        require(not path.is_symlink(), f'Symlink {rel}')
        if path.is_file():
            yield path, str(rel)


def validate():
    self_test()
    expected = {}
    for line in (ROOT / 'verification/files.sha256').read_text().splitlines():
        digest, rel = line.split('  ', 1)
        require(re.fullmatch('[0-9a-f]{64}', digest), rel)
        require(not Path(rel).is_absolute() and '..' not in Path(rel).parts, rel)
        require(rel not in expected, f'Duplicate {rel}')
        expected[rel] = digest
    actual = dict((rel, path) for path, rel in payload())
    require(set(actual) == set(expected) | {'verification/files.sha256'}, 'File inventory differs')
    for rel, digest in expected.items():
        require(hashlib.sha256(actual[rel].read_bytes()).hexdigest() == digest, f'Hash mismatch {rel}')
    require(not (ROOT / '.github').exists(), 'Unexpected automation')
    sources = load('verification/lean-sources.json')
    require(set(sources) == {r for r in actual if r.endswith('.lean')}, 'Lean inventory differs')
    modules = set()
    for rel in sources:
        parts = Path(rel).parts
        if parts[0] == 'vendor':
            parts = parts[2:]
            if parts[0] == 'upstream':
                parts = parts[1:]
        elif parts[0] == 'comparators':
            parts = parts[1:]
        modules.add('.'.join(Path(*parts).with_suffix('').parts))
    holes = []
    for rel, info in sources.items():
        text = (ROOT / rel).read_text()
        require(token_hash(text) == info['executable_token_sha256'], f'Token mismatch {rel}')
        code = ''
        for kind, value in spans(text):
            if kind == 'identifier' and value in {'sorry', 'admit', 'axiom'}:
                holes.append((rel, value))
            code += value if kind != 'comment' else ''.join('\n' if c == '\n' else ' ' for c in value)
        for imp in re.findall(r'(?m)^\s*(?:public\s+)?(?:meta\s+)?import\s+([\w.]+)', code):
            public = {'Mathlib', 'Lean', 'Std', 'Init', 'Batteries', 'Aesop', 'Qq', 'Plausible',
                      'ProofWidgets', 'ImportGraph', 'LeanSearchClient', 'Lake', 'Cli'}
            require(imp in modules or imp.split('.')[0] in public, f'Unresolved import {rel}: {imp}')
    require(holes == [('comparators/Challenge.lean', 'sorry')] * 4, f'Unexpected proof holes {holes}')
    rootpins = {p['name']: p['rev'] for p in load('lake-manifest.json')['packages'] if p['type'] == 'git'}
    for path in sorted(ROOT.rglob('lake-manifest.json')):
        if '.lake' in path.relative_to(ROOT).parts:
            continue
        lock = json.loads(path.read_text())
        for pkg in lock['packages']:
            if pkg['type'] == 'git':
                require(pkg['rev'] == rootpins[pkg['name']], f'Pin mismatch {path}')
                require(re.fullmatch('[0-9a-f]{40}', pkg['rev']), 'Unpinned dependency')
                require(pkg['url'].split('/')[3] in {'leanprover', 'leanprover-community'}, 'Nonpublic dependency')
            else:
                require(pkg['type'] == 'path', 'Unexpected dependency type')
                local = (path.parent / pkg['dir']).resolve()
                require(local.is_relative_to(ROOT) and (local / 'lakefile.toml').is_file(), f'Invalid local dependency {local}')
    config = tomllib.loads((ROOT / 'lakefile.toml').read_text())
    require(config['defaultTargets'] == ['OrbitalBeta'], 'Default build target changed')
    for rel in ['comparators/comparator.json', 'comparators/lean4lean.json']:
        cfg = load(rel)
        require(set(cfg['theorem_names']) == TARGETS and set(cfg['permitted_axioms']) == AXIOMS, rel)
        require(cfg['challenge_module'] == 'Challenge' and cfg['solution_module'] == 'Solution', rel)
    require(load('comparators/lean4lean.json')['external_kernels'] == {'lean4lean': ['lean4lean', '--import']}, 'Kernel configuration')
    ledger = load('verification/statements.json')
    require({x['declaration'] for x in ledger['statements']} == TARGETS, 'Statement inventory')
    for rel in ['comparators/Challenge.lean', 'comparators/Solution.lean']:
        text = (ROOT / rel).read_text()
        for statement in ledger['statements']:
            name = statement['declaration'].split('.')[-1]
            match = re.search(r'theorem ' + name + r' :\n(.*?) :=\n', text, re.S)
            require(match and token_hash(match[1]) == statement['type_token_sha256'], f'Statement drift {name}')
    print(f'PASS: {len(actual)} files, {len(sources)} Lean token contracts, import closure, local dependencies, exact public pins and four isolated challenge placeholders.')


def check_axioms(path):
    found = set()
    for name, raw in re.findall(r"'([^']+)' depends on axioms:\s*\[([^]]*)\]", Path(path).read_text(), re.S):
        require({x.strip() for x in raw.split(',') if x.strip()} <= AXIOMS, f'Unexpected axiom {name}')
        found.add(name)
    require(TARGETS <= found, 'Missing solution axiom reports')
    print('PASS: all four Solution axiom reports meet the allowlist.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser()
    parser.add_argument('--axiom-log')
    args = parser.parse_args()
    validate()
    if args.axiom_log:
        check_axioms(args.axiom_log)

"""Freeze the eCFR section index, citation and measurement windows, and case text."""
import gzip
import hashlib
import json
from pathlib import Path
import re
import subprocess
import sys
import xml.etree.ElementTree as ET

DATE = '2026-12-10'
API = 'https://www.ecfr.gov/api/versioner/v1'
OUT = Path('data/federal')
CACHE = Path(sys.argv[1] if len(sys.argv) > 1 else 'sources/ecfr')

# A single section, not §§ lists, ranges, or a prefix of a longer identifier.
REF = re.compile(r'(?<![\w§])(?:(\d{1,2}) CFR (?:§ *)?|§ *)(\d+\.\d+[a-zA-Z0-9]*(?:(?:\([\da-zA-Z]+\))*-[a-zA-Z0-9]+)*)(?![\w–-]|\.\w)')
NUMBER = r'(?:\d{1,3}(?:,\d{3})+|\d+)(?:\.\d+)?'
US = r'inches|inch|in\.?|feet|foot|ft\.?|yards?|yd\.?|miles?|mi\.?'
SI = r'millimeters?|centimeters?|meters?|kilometers?|mm|cm|m|km'
PAIR = re.compile(rf'(?<![\w.,/–-])({NUMBER}) ({US}|{SI}) \(({NUMBER}) ({US}|{SI})\)', re.I)
COMPOUND = re.compile(r'(?:±|\d (?:feet|foot|ft\.?)(?:,| and)?) *$', re.I)
UNITS = {'in': 'inch', 'ft': 'foot', 'feet': 'foot', 'yd': 'yard', 'mi': 'mile',
         'millimeter': 'mm', 'centimeter': 'cm', 'meter': 'm', 'kilometer': 'km', 'inches': 'inch'}


def unit(s):
    s = s.lower().rstrip('.')
    return UNITS.get(s, UNITS.get(s.removesuffix('s'), s.removesuffix('s')))


def download(name, url):
    path = CACHE / name
    if not path.exists():
        tmp = path.with_suffix('.partial')
        subprocess.run(['curl', '--compressed', '-fsSL', '--retry', '5', url, '-o', tmp], check=True)
        tmp.replace(path)
    return path


def sections(path, title):
    for event, node in ET.iterparse(path, events=('start', 'end')):
        if node.get('TYPE') == 'TITLE' and event == 'start':
            assert node.get('N') == str(title)
        if event != 'end' or node.get('TYPE') != 'SECTION':
            continue
        head = ' '.join(node.findtext('HEAD', '').split())
        lines = [' '.join(''.join(p.itertext()).split()) for p in node.findall('P') + node.findall('EXTRACT/P')]
        yield node.attrib['N'], head, lines
        node.clear()


def window(line, m):
    return line[max(0, m.start()-60):m.end()+75]


def observations(t, key, lines):
    seen = set()
    for line in lines:
        if '§' in line or ' CFR ' in line:
            for m in REF.finditer(line):
                explicit, dest = m.groups()
                if not explicit and (key.partition('.')[0] != dest.partition('.')[0] or
                                     line[:m.start()].rstrip().endswith(('CFR', 'C.F.R.', 'U.S.C.'))):
                    continue
                target = int(explicit or t)
                if not 1 <= target <= 50 or (target, dest) in seen:
                    continue
                seen.add((target, dest))
                yield 'ref', t, key, target, dest, window(line, m)
        if ' (' in line:
            for m in PAIR.finditer(line):
                a, u, b, v = m.groups()
                if COMPOUND.search(line[max(0, m.start()-24):m.start()]):
                    continue
                if bool(re.fullmatch(US, u, re.I)) == bool(re.fullmatch(US, v, re.I)):
                    continue
                yield 'length', t, key, a.replace(',', ''), unit(u), b.replace(',', ''), unit(v), window(line, m)


def write(f, *fields):
    f.write(('\t'.join(map(str, fields)) + '\n').encode())


def main():
    CACHE.mkdir(parents=True, exist_ok=True)
    OUT.mkdir(parents=True, exist_ok=True)
    titles = json.loads(download('titles.json', f'{API}/titles.json').read_text())['titles']
    assert [row['number'] for row in titles] == list(range(1, 51))
    wanted = {ref.partition(':')[0] for line in (OUT / 'cases.txt').read_text().splitlines()
              for ref in line.split('|')[-1].split(';')}
    excerpts, sources = {}, []
    with gzip.GzipFile(OUT / 'index.tsv.gz', 'wb', mtime=0) as index, \
            gzip.GzipFile(OUT / 'checks.tsv.gz', 'wb', mtime=0, compresslevel=6) as checks:
        for title in titles:
            t = title['number']
            info = dict(title=t, name=title['name'], sections=0)
            sources.append(info)
            if t == 35:
                assert title['reserved']
                continue
            assert title['up_to_date_as_of'] >= DATE
            url = f'{API}/full/{DATE}/title-{t}.xml'
            path = download(f'{t}.xml', url)
            with path.open('rb') as f:
                info.update(url=url, sha256=hashlib.file_digest(f, 'sha256').hexdigest())
            for key, head, lines in sections(path, t):
                info['sections'] += 1
                write(index, t, key, head if '[reserved]' in head.lower() and not lines else '')
                if f'{t}/{key}' in wanted:
                    excerpts[f'{t}/{key}'] = [head, *lines]
                for row in observations(t, key, lines):
                    write(checks, *row)
            assert info['sections'] > 0
            print(t, info['sections'], flush=True)
    history = {}
    for key in ['60.33', '107.5']:
        part = key.partition('.')[0]
        url = f'{API}/full/2024-01-01/title-14.xml?part={part}'
        path = download(f'old{part}.xml', url)
        with path.open('rb') as f:
            history[key] = dict(url=url, sha256=hashlib.file_digest(f, 'sha256').hexdigest())
        [(heading, lines)] = [(h, p) for k, h, p in sections(path, 14) if k == key]
        excerpts[f'2024/14/{key}'] = [heading, *lines]
    (OUT / 'sources.json').write_text(json.dumps(dict(date=DATE, titles=sources, history=history), indent=2) + '\n')
    (OUT / 'sections.json').write_text(json.dumps(excerpts, ensure_ascii=False, indent=2) + '\n')


if __name__ == '__main__':
    main()

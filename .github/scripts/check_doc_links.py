#!/usr/bin/env python3
"""Check local Markdown paths and heading links; compare reports for two Git refs."""

from collections import Counter
from functools import lru_cache
import re
import posixpath
import subprocess
import sys
import unicodedata
from urllib.parse import unquote, urlsplit

INLINE = re.compile(r'(?<!\\)\]\(\s*(?:<([^>\n]+)>|((?:\\[()]|[^()\s]|\([^()\n]*\))+))(?=\s|\))')
REFERENCE = re.compile(r'^ {0,3}\[[^\]\n]+\]:\s*(?:<([^>\n]+)>|(\S+))', re.M)
HEADING = re.compile(r'^ {0,3}#{1,6}(?:\s+|$)(.*)$')
SETEXT = re.compile(r'^ {0,3}(?:=+|-+)\s*$')
FENCE = re.compile(r'^ {0,3}(\x60{3,}|~{3,})(.*)$')
CODE = re.compile(r'(\x60+).*?(?<!\x60)\1(?!\x60)')
HTML_ANCHOR = re.compile(r'<a\b[^>]*?\b(?:id|name)=["\']([^"\']+)["\']', re.I)

def markdown(text):
    """Remove fenced examples and HTML comments, retaining source line numbers."""
    text = re.sub(r'<!--.*?-->', lambda m: '\n' * m[0].count('\n'), text, flags=re.S)
    fence = None
    lines = []
    for line in text.splitlines():
        line = re.sub(r'^(?: {0,3}>\s?)+', '', line)
        marker = FENCE.match(line)
        if fence:
            if marker and marker[1][0] == fence[0] and len(marker[1]) >= len(fence) and not marker[2].strip():
                fence = None
            lines.append('')
        elif marker:
            fence = marker[1]
            lines.append('')
        else:
            lines.append(line)
    return lines

def heading_ids(lines):
    ids, used = set(), set()
    previous = ''
    for line in lines:
        match = HEADING.match(line)
        heading = match[1] if match else previous if SETEXT.fullmatch(line) and previous.strip() else None
        previous = '' if match or heading is not None else line
        ids.update(HTML_ANCHOR.findall(CODE.sub('', line)))
        if heading is None:
            continue
        heading = re.sub(r'\s+#+\s*$', '', heading).strip()
        heading = re.sub(r'!?\[([^\]]*)\]\([^)]*\)', r'\1', heading)
        heading = re.sub(r'<[^>]*>', '', heading).lower()
        stem = ''.join('-' if c == ' ' else c for c in heading
                       if c in ' -_' or unicodedata.category(c)[0] in 'LMN')
        name = stem
        suffix = 1
        while name in used:
            name = f'{stem}-{suffix}'
            suffix += 1
        used.add(name)
        ids.add(name)
    return ids

def issues(files, read):
    """Return (source, destination, reason) as a multiset; lines are diagnostic only."""
    @lru_cache(None)
    def lines(path):
        return markdown(read(path))
    @lru_cache(None)
    def anchors(path):
        return heading_ids(lines(path))
    directories = {''}
    for path in files:
        d = posixpath.dirname(path)
        while d and d not in directories:
            directories.add(d)
            d = posixpath.dirname(d)
    findings = {}
    for path in sorted(files):
        if not path.lower().endswith('.md') or path.startswith('docs/archive/'):
            continue
        for n, line in enumerate(lines(path), 1):
            if line.startswith(('    ', '\t')):
                continue
            visible = CODE.sub('', line)
            for match in list(INLINE.finditer(visible)) + list(REFERENCE.finditer(visible)):
                link = match[1] if match[1] is not None else match[2]
                u = urlsplit(link) if not link.startswith(('/', '//')) else None
                if u is None or u.scheme or u.netloc:
                    continue
                destination = unquote(re.sub(r'\\([()])', r'\1', u.path))
                target = posixpath.normpath(posixpath.join(posixpath.dirname(path), destination)) if destination else path
                if target == '.':
                    target = ''
                anchor = unquote(u.fragment)
                if target not in files and target not in directories:
                    reason = 'missing path'
                elif anchor and target in files and target.lower().endswith('.md') and anchor not in anchors(target):
                    reason = 'missing heading'
                else:
                    continue
                findings.setdefault((path, link, reason), []).append(n)
    return findings

def report(base, candidate):
    before = Counter({k: len(v) for k, v in base.items()})
    after = Counter({k: len(v) for k, v in candidate.items()})
    new = after - before
    print(f'{sum(after.values())} local link warning(s) in candidate; {sum(new.values())} new')
    for (path, link, reason), count in sorted(new.items()):
        print(f'{path}:{candidate[path, link, reason][0]}: {reason}: {link} ({count} new)')
    return bool(new)

def check(ref):
    def git(*args):
        return subprocess.check_output(['git', *args])
    commit = git('rev-parse', '--verify', '--end-of-options', ref + '^{commit}').decode().strip()
    files = {p.decode() for p in git('ls-tree', '-r', '-z', '--name-only', commit).split(b'\0') if p}
    return issues(files, lambda path: git('show', f'{commit}:{path}').decode())

if __name__ == '__main__':
    if len(sys.argv) != 3:
        sys.exit('usage: python3 .github/scripts/check_doc_links.py BASE CANDIDATE')
    sys.exit(report(check(sys.argv[1]), check(sys.argv[2])))

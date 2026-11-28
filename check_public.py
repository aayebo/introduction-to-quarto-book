from pathlib import Path
import sys
p=Path(sys.argv[1] if len(sys.argv)>1 else 'docs')
assert (p/'index.html').is_file(), 'Missing rendered index'
for f in p.rglob('*'):
    assert not f.is_symlink(), f'Symlink: {f}'
    assert not any(x.lower() in {'solutions','instructor-resources','planning','.git'} or 'assessment-manual' in x.lower() or x.lower().endswith('-solutions.md') for x in f.relative_to(p).parts), f'Private path: {f}'
for name in ('interactive/index.html','interactive/models.js','interactive/worksheet.html','companion-starters.zip'):
    assert (p/name).is_file(), f'Missing {name}'
print('Artifact path checks passed; manual content and browser review still required.')

"""Compare both printed discipline tables with the class and spellbook records."""
import re


def audit_prices(design, pages, bbox_pages, ns):
    classes = sorted((design / 'classes').glob('*.md'))
    spellbook_fields = {
        re.search(r'^Discipline: (.+)$', p.read_text(), re.M)[1]
        for p in (design / 'spellbooks').glob('*.md')
    }
    errors = []
    matrix_pages = [page for page in pages if re.search(r'^Discipline costs by class\s*$', page, re.M)]
    if len(matrix_pages) != 1:
        return ['Expected one combined discipline cost table']
    matrix = matrix_pages[0]
    class_names = [cp.stem.title() for cp in classes]
    if not any(line.split() == ['Discipline', *class_names] for line in matrix.splitlines()):
        errors.append('Combined discipline table has missing or misplaced class headings')
    groups = {}
    group = None
    for line in matrix.splitlines():
        cells = line.split()
        if line.strip() in ('Spellbook disciplines', 'Technique disciplines'):
            group = line.strip()
            groups[group] = {}
        elif group and len(cells) == len(classes) + 1 and all(v in {'1', '2', '3'} for v in cells[1:]):
            groups[group][cells[0]] = cells[1:]
    if set(groups.get('Spellbook disciplines', {})) != spellbook_fields:
        errors.append('Combined table does not identify every spellbook discipline')
    matrix_rows = {d: costs for rows in groups.values() for d, costs in rows.items()}
    if len(matrix_rows) != 21:
        errors.append('Combined discipline table must have 21 distinct rows')

    for col, cp in enumerate(classes):
        expected = {}
        for dp, names in re.findall(r'\*\*([1-3]) DP:\*\* ([^.]+)\.', cp.read_text()):
            entries = set(names.split(', '))
            expected[dp] = [entries & spellbook_fields, entries - spellbook_fields]
            for discipline in entries:
                if discipline not in matrix_rows or matrix_rows[discipline][col] != dp:
                    errors.append(f'Combined price mismatch for {cp.stem}, {discipline}')
        openings = [i for i, page in enumerate(pages)
                    if re.search(r'^\s*' + cp.stem.title() + r'\s*$', page, re.M)
                    and re.search(r'Cost\s+Spellbook disciplines\s+Technique disciplines', page)]
        if len(openings) != 1:
            errors.append('Missing class cost table on the opening page for ' + cp.stem)
            continue
        words = [(float(w.get('yMin')), float(w.get('xMin')), w.text or '')
                 for w in bbox_pages[openings[0]].findall('.//x:word', ns)]
        # Column boundaries come from the printed headers, so a wrapped price
        # list stays associated with the correct class, cost and discipline type.
        head = next(y for y, x, word in words if word == 'Cost')
        left, right = [next(x for y, x, w in words if abs(y - head) < 1 and w == title)
                       for title in ('Spellbook', 'Technique')]
        end = min(y for y, x, word in words if y > head and word == 'Level')
        rows = sorted((y, w) for y, x, w in words if head < y < end and x < left - 1 and w in {'1', '2', '3'})
        printed = {}
        for i, (y, cost) in enumerate(rows):
            bottom = rows[i + 1][0] if i + 1 < len(rows) else end
            printed[cost] = []
            for start, stop in ((left, right), (right, 612)):
                values = sorted((round(yy, 1), xx, w) for yy, xx, w in words
                                if y - 1 <= yy < bottom - 1 and start - 1 <= xx < stop - 1)
                names = ' '.join(w for _, _, w in values).replace('\u00ad ', '').replace('\u00ad', '')
                printed[cost].append(set() if names == '—' else set(re.split(r',\s*', names)))
        if printed != expected:
            errors.append('Class-page prices or discipline groups differ from ' + cp.name)
    return errors

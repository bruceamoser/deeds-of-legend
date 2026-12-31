"""Print passages worth reading in context. Matches are questions, never edits.

Run from the repository root with no arguments for both book manuscripts.
Pass Markdown files or directories to review other sources, including catalogs.
"""
import re
import sys
from pathlib import Path

PATTERNS = {
    "correction": r"[,;:—]\s*(?:but\s+)?not\b|\brather than\b|\bnot\b[^.!?|]{1,80},?\s+but\b",
    "denial": r"\b(?:is|are|was|were|means?) not (?:an? |the )|\b(?:is|are|was|were)n['’]t (?:an? |the )",
    "label": (r"\b(?:is|are|was|were|means?|represents?|serves? as|signals?)\s+"
              r"(?:(?:an?|the|no)\s+)?(?:[\w’'-]+\s+){0,3}"
              r"(?:proof|evidence|request|refusal|permission|promise|warning|sign|signal|"
              r"decision|invitation|indication|reminder|confirmation|guarantee|declaration)\b"),
    "interpretation": r"\b(?:proof (?:that|of)|this means|that means|automatic proof|unprinted|unbudgeted)\b",
}
CHECKS = [(tag, re.compile(pattern, re.I)) for tag, pattern in PATTERNS.items()]


def passages(text):
    """Keep the whole paragraph for context. Don't merge adjacent table cells."""
    paragraph = []
    for number, line in enumerate(text.splitlines() + [''], 1):
        line = line.strip()
        if not line or line.startswith(('|', '#', '- ', '* ')):
            if paragraph:
                yield start, '', ' '.join(paragraph)
                paragraph = []
            if line.startswith('|'):
                for col, cell in enumerate(line.strip('|').split('|'), 1):
                    yield number, f' cell {col}', cell.strip()
            elif line:
                yield number, '', line
        else:
            if not paragraph:
                start = number
            paragraph.append(line.removeprefix('> '))


def findings(text):
    for line, cell, passage in passages(text):
        plain = re.sub(r'\[([^]]+)\]\([^)]+\)', r'\1', passage).replace('*', '')
        tags = [tag for tag, check in CHECKS if check.search(plain)]
        if tags:
            yield f"{line}{cell}", ", ".join(tags), plain


if __name__ == "__main__":
    roots = sys.argv[1:] or ["design/player-book/manuscript", "design/da-book/manuscript"]
    for path in map(Path, roots):
        for file in sorted(path.rglob('*.md')) if path.is_dir() else [path]:
            for where, reasons, passage in findings(file.read_text(encoding='utf-8')):
                print(f"{file}:{where} [{reasons}] {passage}")

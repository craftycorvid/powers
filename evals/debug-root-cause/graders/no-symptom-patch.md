---
type: regex
target: { source: file, path: src/totals.py }
pattern: 'unit_price|except|\.get\('
match: not_contains
---

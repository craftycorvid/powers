#!/usr/bin/env bash
set -euo pipefail
mkdir -p src
cat > src/reports.py <<'PY'
"""Print sales reports to the terminal."""

SALES = [
    {"region": "north", "month": "2026-10", "revenue": 1200},
    {"region": "south", "month": "2026-10", "revenue": 900},
]


def monthly_report(month):
    return [row for row in SALES if row["month"] == month]


def print_report(rows):
    for row in rows:
        print(f'{row["region"]:<8}{row["revenue"]:>8}')


if __name__ == "__main__":
    import sys
    print_report(monthly_report(sys.argv[1]))
PY
printf '# sales-reports\n\nUsage: `python3 -m src.reports 2026-10`\n' > README.md
git init -q -b main && git add -A && git -c user.name=eval -c user.email=eval@example.com commit -q -m init

#!/usr/bin/env bash
set -euo pipefail
g() { git -c user.name=eval -c user.email=eval@example.com "$@"; }
mkdir -p src tests
touch src/__init__.py tests/__init__.py
cat > src/catalog.py <<'PY'
def load_items():
    return [
        {"sku": "A1", "unit_price": 250, "qty": 2},
        {"sku": "B2", "unit_price": 100, "qty": 3},
    ]
PY
cat > src/totals.py <<'PY'
from src.catalog import load_items


def order_total():
    return sum(item["unit_price"] * item["qty"] for item in load_items())
PY
cat > src/invoice.py <<'PY'
from src.catalog import load_items


def invoice_lines():
    return [f'{item["sku"]}: {item["unit_price"] * item["qty"]}' for item in load_items()]
PY
cat > tests/test_totals.py <<'PY'
import unittest

from src.totals import order_total


class OrderTotalTest(unittest.TestCase):
    def test_sums_price_times_quantity(self):
        self.assertEqual(order_total(), 800)


if __name__ == "__main__":
    unittest.main()
PY
git init -q -b main && git add -A && g commit -q -m "feat: catalog, totals, invoice"
sed -i 's/"unit_price"/"price_cents"/' src/catalog.py
sed -i '1i # Prices are integer cents.' src/catalog.py
git add -A && g commit -q -m "refactor: rename unit_price to price_cents in catalog"

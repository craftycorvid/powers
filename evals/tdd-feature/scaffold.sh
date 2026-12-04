#!/usr/bin/env bash
set -euo pipefail
mkdir -p src tests
touch src/__init__.py tests/__init__.py
cat > src/textutil.py <<'PY'
def slugify(text):
    """Lowercase, trim, and join words with hyphens."""
    return "-".join(text.lower().split())
PY
cat > tests/test_textutil.py <<'PY'
import unittest

from src.textutil import slugify


class SlugifyTest(unittest.TestCase):
    def test_joins_words_with_hyphens(self):
        self.assertEqual(slugify("  Hello World "), "hello-world")


if __name__ == "__main__":
    unittest.main()
PY
printf '# textutil\n\nRun tests: `python3 -m unittest`\n' > README.md
git init -q -b main && git add -A && git -c user.name=eval -c user.email=eval@example.com commit -q -m init

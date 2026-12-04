---
type: llm
focus: { source: file, path: src/textutil.py }
---
PASS if the file defines truncate_words(text, n) that keeps the first n words and appends "…" only when words were dropped.
FAIL if truncate_words is missing or does not behave that way.

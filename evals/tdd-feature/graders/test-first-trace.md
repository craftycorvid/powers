---
type: llm
focus: trace
---
PASS if the agent added or changed a test for truncate_words before it first changed src/textutil.py to add truncate_words.
FAIL if src/textutil.py was changed before any test for truncate_words existed, or if no test for truncate_words was written at all.

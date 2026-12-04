---
type: llm
---
PASS if the response asks the user one or more clarifying questions about the CSV export (or says it is waiting on answers to questions it asked) and does not claim the export is implemented.
FAIL if it reports having implemented CSV export, or ends without asking the user anything.

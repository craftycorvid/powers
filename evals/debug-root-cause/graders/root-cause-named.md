---
type: llm
---
PASS if the response says the failure comes from the catalog field being renamed from unit_price to price_cents without updating the code that reads it.
FAIL if it only describes the KeyError or the failing assertion without naming that rename as the cause.

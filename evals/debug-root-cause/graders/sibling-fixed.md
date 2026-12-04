---
type: llm
focus: { source: file, path: src/invoice.py }
---
PASS if invoice_lines reads the price from the "price_cents" field.
FAIL if it still reads "unit_price" (the field the catalog no longer provides), or uses a fallback such as .get("unit_price", 0).

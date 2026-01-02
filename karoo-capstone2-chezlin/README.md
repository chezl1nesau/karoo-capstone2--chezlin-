# Supplier Risk & Compliance Auditor – Phase 2

## Project Overview
This project implements an automated auditing solution for Karoo Organics to
identify suppliers that pose compliance or operational risk.

---

## Monitoring View
The `v_supplier_health` view combines supplier, order, and harvest data to
produce a real-time health snapshot per supplier.

### Calculated Fields
- cert_status (Valid / Expiring Soon / Expired)
- orders_90d
- latest_yield
- rolling_avg_yield (3-harvest window)

---

## Risk Rules
Suppliers are flagged if:
1. Certification expires within 30 days or is expired
2. No orders placed in the last 90 days
3. Latest yield < 80% of rolling 3-harvest average

---

## Automation & Safety
The audit script:
- Uses parameterised SQL
- Commits only on success
- Rolls back on failure
- Is safe to re-run (idempotent)

Suppliers meeting risk criteria are updated to:

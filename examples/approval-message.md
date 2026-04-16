# Example: Approval Message

What a Hard Stop Gate approval request looks like.

---

**Context:** Agent has finished migrating the production Postgres schema on staging. All tests pass. Ready to apply the same migration to production.

**Agent posts:**

```
Approval Needed

Gate: Irreversible Data (Production DB Migration)
Task: Apply schema migration 20260416_add_subscription_states to prod Postgres
Scope:
  - Adds 2 columns to `subscription` table: `state` (enum), `state_changed_at` (timestamp)
  - Backfills existing rows (3,482 rows) from `status` column
  - Adds composite index on (user_id, state)
  - Estimated downtime: 0 (online migration)
  - Backward compatible with current code (new columns ignored)

Test results:
  - Type-check: pass
  - Build: pass
  - E2E (all): 102/102 pass
  - Staging migration: applied successfully, verified with 500 sample rows

Staging URL: https://staging.example.com (migration applied, app functional)

Risk: Medium
  - Backfill writes to 3,482 rows — not huge but not trivial
  - New index build is online but takes ~30s
  - If backfill query has a bug, affects all existing subs

Rollback:
  - Migration has a `down.sql` — drops columns and index cleanly
  - If backfill corrupts state column, restore from point-in-time backup
    (PITR available, tested last month)
  - Rollback tested on staging: clean, 12 seconds

Reply "approve" to proceed or "changes: [feedback]" to revise.
```

---

**Notes:**

- Specific: exact columns, row counts, index definition
- Quantified risk: "Medium" with reasoning, not just "low risk"
- Rollback plan documented AND tested
- Test evidence attached
- One-word reply gets things moving

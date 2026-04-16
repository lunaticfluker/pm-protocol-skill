# Example: Session Start

What a proper session start looks like with pm-protocol.

---

**User:** ship the new pricing page

**Agent** (following protocol):

1. Reads `CLAUDE.md` — project is a SaaS with Next.js + Stripe
2. Reads `memory/MEMORY.md` index → reads `session_log.md`, `deploy_checklist.md`, `project_status.md`
3. Sees last session left "pricing copy rewrite in progress" open
4. Loads skills: `copywriting`, `page-cro`, `pricing-strategy`, `ui-ux-pro-max`
5. States plan:

> Finishing the open pricing copy rewrite first, then building the page component. Will run type-check + build + e2e before marking done. No prod deploy — that's a Gate 1 approval.

6. Executes.

---

**What didn't happen (and that's the point):**

- Didn't ask "what's the tech stack?" — read it from CLAUDE.md
- Didn't ask "what was I doing last time?" — read it from session_log
- Didn't start coding before loading skills
- Didn't pick a new task when an old one was open
- Didn't propose deploying to prod without approval

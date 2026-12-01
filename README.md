# pm-protocol

Autonomous session lifecycle for Claude Code. Start protocol → skill loading → hard gates → testing discipline → session end automation (blog draft + log + memory cleanup + git push check + publish check).

## What it is

The operating manual for autonomous PM/engineer agents. Installs a global `~/.claude/CLAUDE.md` that loads in every project, plus a callable `pm-protocol` skill.

## Why

Solo founders and autonomous setups lose context between sessions, skip tests, patch reactively, forget to log work. This enforces the full lifecycle so the agent acts like a senior engineer with a checklist, not a helpful chatbot.

## What you get

- **Session start protocol** — reads project CLAUDE.md + memory files before any work
- **Auto-load matching skills** before writing code (maps 25+ task types to skills)
- **Hard stop gates** for production deploys, irreversible data, payments, security
- **Universal "done" criteria** — tests pass, type-check clean, build succeeds, no stray logs
- **The build loop** — design → spec → test → code → spec; every design drawn as a flow; spec and code kept 100% in sync
- **Separate checks** — a fresh agent checks the work before the owner sees it, with a three-level finding scale (blocks · fault · polish) and two clean rounds
- **Auto session-end** — blog draft + session log + memory cleanup + push check + publish check (no need to ask)
- **Response style** — cause + fix, no preamble; tasks presented as You · Me · Waiting, numbered straight through
- **Global infrastructure** — the six layers an agent system needs before it can be copied for a client

## Your own rulings: the owner layer

The skill is the generic core. Keep your own rulings, in your own words and with the stories behind them, in
`~/.claude/pm-owner.md`, using the same section numbers. The skill tells every session to read it, and it wins where it
differs. It never goes in this repo: install and updates never touch it.

## Install

```bash
curl -fsSL https://raw.githubusercontent.com/lunaticfluker/pm-protocol-skill/main/install.sh | bash
```

### What install does

- Writes `~/.claude/skills/pm-protocol/SKILL.md` — **always overwrites, no prompt.** If you have edited your local `SKILL.md`, commit and push it first or the edit is lost.
- Writes `~/.claude/CLAUDE.md` — prompts if it already exists, and backs up to `~/.claude/CLAUDE.md.backup.<timestamp>` before overwriting.

The prompt reads from `/dev/tty`, so it works under `curl | bash`. With no terminal available (CI, non-interactive) it **skips** rather than overwriting — pass `FORCE=1` to override.

### Manual install

```bash
# 1. Clone
git clone https://github.com/lunaticfluker/pm-protocol-skill.git
cd pm-protocol-skill

# 2. Install skill
mkdir -p ~/.claude/skills/pm-protocol
cp SKILL.md ~/.claude/skills/pm-protocol/SKILL.md

# 3. Install global CLAUDE.md — back up first, this overwrites
[ -f ~/.claude/CLAUDE.md ] && cp ~/.claude/CLAUDE.md ~/.claude/CLAUDE.md.backup.$(date +%s)
cp CLAUDE.md.template ~/.claude/CLAUDE.md
```

> **If you have customised `~/.claude/CLAUDE.md`, diff before you copy.** The template is a full replacement, not a merge:
> ```bash
> diff CLAUDE.md.template ~/.claude/CLAUDE.md
> ```

## Usage

Automatic once installed. Every Claude Code session will:

1. Read the protocol on start
2. Apply rules throughout the session
3. Run the session-end protocol when work wraps

To invoke mid-session (e.g. if discipline slips): reference the `pm-protocol` skill by name, or re-read `~/.claude/CLAUDE.md`.

## Compatibility

- Claude Code CLI
- Claude Code VSCode extension
- Claude Agent SDK sessions
- Any Claude setup that reads `~/.claude/CLAUDE.md`

## Project CLAUDE.md — what to keep vs drop

Once this is installed, your per-project `CLAUDE.md` should only contain project-specific content:

**Keep in project CLAUDE.md:**
- Project overview, architecture diagram
- Dev commands (paths, scripts)
- Database config / schema specifics
- Key patterns (job queues, auth setup, rate limits)
- Pricing / product details
- Design rules specific to the brand
- External services list
- Project-specific hard gates (extends universal gates)
- Project-specific test commands

**Drop from project CLAUDE.md (now in global):**
- Session start protocol
- Skill loading table
- Hard gates template
- Git safety rules
- Coding standards meta-rules
- Testing "done" criteria
- Approval message format
- Session end protocol
- Response style

## Not a replacement for

- `superpowers-debug` — use for actual debugging
- `superpowers-plan` — use for executing multi-task plans
- `superpowers-tdd` — use for TDD workflows

This protocol wraps around those. It tells you *when* to invoke them and *what* discipline to apply around them.

## Examples

See [`examples/`](./examples/):

- `session-start.md` — what a properly-started session looks like
- `session-end.md` — what the auto session-end protocol produces
- `approval-message.md` — sample Gate 1 approval request

## License

MIT

## Credits

By **FLUKER FREEFORM** — [freeformsystems.ai](https://freeformsystems.ai)

Extracted from real-world autonomous agent work. Patterns refined over months of multi-session solo-founder engineering.

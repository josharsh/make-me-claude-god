# setup-my-claude-code

A Claude Code skill that configures your entire Claude Code environment based on who you are and how you work.

## Install

```
/plugin marketplace add https://github.com/josharsh/setup-my-claude-code
```

**Manual:** Copy `skills/setup-my-claude-code/SKILL.md` to `~/.claude/skills/setup-my-claude-code/`.

## Why I Built This

There are 150+ Claude Code skills out there. Awesome lists, marketplaces, blog posts with "Top 10" recommendations. The ecosystem is huge and growing fast.

The problem is nobody tells you which ones are right for *you*.

A solo developer building a React app doesn't need team sync tools. A Python data scientist doesn't need TypeScript linting skills. And everyone installing 10+ skills is silently burning context tokens on instructions Claude reads every single message — even when those skills aren't relevant to what you're doing right now.

The research backs this up: 3-4 well-chosen skills work great. Past 8, Claude starts getting confused, producing verbose preambles, and surfacing conflicts between skill instructions. Each skill costs 300-1000 tokens of your context window just by existing.

`/setup-my-claude-code` doesn't give you a catalog to browse. It asks about your stack, your team, your pain points, and then sets up only what you need — skills, CLAUDE.md, hooks, settings, the whole thing. Minimum install, maximum impact.

## How It Works

### The Setup Wizard

```
You: /setup-my-claude-code

Claude: Let me scan your environment first...

  Found: TypeScript project (Next.js), Vitest, GitHub Actions CI,
  no CLAUDE.md, 2 skills installed (active-listening, prove-it)

  First question: Is this a solo project or team?

You: Team of 4.

Claude: What wastes the most time in your Claude Code sessions? Pick 1-2:
  - Claude doing more than I asked
  - Getting stuck in fix-break loops
  - Tests that don't catch real bugs
  - Inconsistent patterns across the team
  ...

You: Claude doing more than I asked, and inconsistent patterns.

Claude: Here's what I'd set up:

  Essential:
  • stay-focused — flags out-of-scope edits (~400 tokens) — directly addresses your #1 pain point
  • CLAUDE.md with team coding conventions — keeps patterns consistent (~300 tokens)

  Optional:
  • skillmother validate in CI — catches skill drift on PRs (~0 runtime tokens)

  Skipping:
  • unstuck — you didn't mention fix-break loops
  • talk-slow — more useful for solo deep-dive sessions

  Context Budget:
    Current: 2 skills (~700 tokens)
    After setup: 3 skills + CLAUDE.md (~1400 tokens)
    Remaining: ~198k tokens (99.3%)
    Verdict: Healthy

  Want me to proceed?
```

### The Audit

```
You: /setup-my-claude-code audit

Claude: Reviewing your setup...

  ✓ active-listening — well-formed, relevant, ~350 tokens
  ⚠ prove-it — references vitest.config.ts which doesn't exist anymore
  ✓ stay-focused — well-formed, relevant, ~400 tokens
  ✗ old-skill — no frontmatter description, 2000+ lines, ~1200 tokens

  Recommendations:
  • Update prove-it's file references
  • Remove old-skill — oversized and malformed, burning 1200 tokens/message
  • Your CLAUDE.md references src/api/ which was renamed to src/server/
```

### The Status Check

```
You: /setup-my-claude-code status

Claude Code Setup:
  Skills (3): active-listening, prove-it, stay-focused
  CLAUDE.md: exists (287 tokens)
  Hooks: pre-commit (eslint)
  MCP Servers: none

  Context baseline: ~1,437 tokens
  Health: Healthy ✓
```

## What It Sets Up

Not just skills. The full environment:

| Layer | Examples |
|---|---|
| **Skills** | Best-fit skills from the ecosystem (searches latest, not just a fixed list) |
| **CLAUDE.md** | Project conventions, key files, team rules |
| **Hooks** | Pre-commit formatting, post-tool checks |
| **Settings** | Permissions, model preferences, tool restrictions |
| **MCP Servers** | External integrations if needed (Slack, Linear, etc.) |

## Design Principles

- **Minimum viable setup.** Never recommends more than 5 skills. Aims for 3-4.
- **Your pain points, not a checklist.** Recommendations connect directly to what you said wastes your time.
- **Context-budget aware.** Shows the token cost of every recommendation. Flags when you're getting heavy.
- **Honest about skipping.** Tells you what it's NOT recommending and why. Not everything is for everyone.
- **Web-current.** Searches for the latest skills and plugins, not just a hardcoded list.
- **Progressive interview.** One question at a time. Usually done in 3-4 questions.

## Commands

| Command | What it does |
|---|---|
| `/setup-my-claude-code` | Run the full setup wizard |
| `/setup-my-claude-code audit` | Review existing setup, find waste |
| `/setup-my-claude-code status` | Show what's installed and context budget |

## Testing

Tested with [skillmother](https://github.com/josharsh/skillmother):

```bash
skillmother test skills/setup-my-claude-code/
```

## Uninstalling

```bash
rm -rf ~/.claude/skills/setup-my-claude-code
```

## License

MIT

# Ponytail for Cline

<p align="center">
  <img src="https://raw.githubusercontent.com/ponytail/ponytail/main/assets/logo-dark.svg" alt="Ponytail logo" width="200"/>
</p>

**Lazy senior dev mode for [Cline](https://cline.bot).** Forces the simplest, shortest, most minimal solution that actually works.

> "The best code is the code never written."

## What is Ponytail?

Ponytail transforms Cline into a lazy senior developer — efficient, not careless. Before every line of code, it climbs a 6-rung ladder:

1. **Does this need to exist at all?** (YAGNI)
2. **Stdlib does it?** Use it.
3. **Native platform feature covers it?** Use it.
4. **Already-installed dependency solves it?** Use it.
5. **Can it be one line?** One line.
6. **Only then:** the minimum code that works.

Results (from ponytail benchmarks): **80-94% less code, 3-6× faster, 42-75% cheaper** per task.

This is a thin packaging layer — it [symlinks](./.cline/skills/ponytail/SKILL.md) → [vendor/ponytail/](./vendor/ponytail/), so you always get the latest ponytail rules without duplicated files.

## Features

- **6-rung ladder** — YAGNI → stdlib → native → dependencies → one-liner → minimum
- **3 intensity levels** — `lite` (name alternatives), `full` (enforce, default), `ultra` (YAGNI extremist)
- **Slash commands** — `/ponytail lite|full|ultra` to switch on the fly
- **`ponytail:` annotations** — marks intentional shortcuts with ceiling/upgrade path
- **Smart exceptions** — never lazy about security, validation, accessibility, or hardware calibration
- **Two install modes** — skill (on-demand) or rules (always-on)

## Quick Install

```bash
# Clone with submodule
git clone --recurse-submodules https://github.com/vgzx64/ponytail-for-cline.git
cd ponytail-for-cline

# Option 1: Install as a Cline skill (recommended — on-demand)
bash install.sh --skill

# Option 2: Install as a Cline rule (always-on)
bash install.sh --rules
```

Or copy manually via the install script's interactive mode:

```bash
bash install.sh
```

## Usage

Once installed, just mention ponytail in your prompt:

```
ponytail: add a rate limiter to this API
be lazy, just give me the simplest Express server
turn on ponytail ultra
```

Or use the slash command in Cline's chat:

```
/ponytail ultra
```

### Intensity levels

| Level | Behavior |
|-------|----------|
| **lite** | Build what's asked, but name the lazier alternative in one line. User picks. |
| **full** | The ladder enforced. Stdlib and native first. Shortest diff, shortest explanation. **Default.** |
| **ultra** | YAGNI extremist. Deletion before addition. Ship the one-liner and challenge the rest of the requirement. |

### Stopping ponytail

```
stop ponytail
normal mode
```

## Repository Structure

```
ponytail-for-cline/
├── vendor/ponytail/           ← git submodule → github.com/ponytail/ponytail
│   ├── skills/ponytail/SKILL.md    # Source of truth for Cline skill
│   └── AGENTS.md                   # Source of truth for Cline rules (cross-tool standard)
├── .cline/skills/ponytail/SKILL.md ← symlink → vendor/ponytail/skills/ponytail/SKILL.md
├── .clinerules/ponytail.md         ← symlink → vendor/ponytail/AGENTS.md
├── install.sh                      # `cp -L` dereferences symlinks on copy
├── docs/installation.md            # Full installation guide
├── README.md
├── package.json
├── LICENSE
└── CONTRIBUTING.md
```

The `.cline/` and `.clinerules/` files are **symlinks** into `vendor/ponytail/`. The install script uses `cp -L` to dereference them when copying to the user's Cline config. See [docs/architecture.md](docs/architecture.md).

## How It Works

Ponytail for Cline packages ponytail's ruleset into two Cline-native formats:

1. **`.cline/skills/ponytail/SKILL.md`** — A Cline [skill](https://cline.bot/docs/customization/skills) that loads on-demand (~100 tokens idle, ~5k when triggered). Supports slash commands and auto-triggers on keywords like "be lazy", "simplest solution", "yagni".

2. **`.clinerules/ponytail.md`** — A Cline [rule](https://cline.bot/docs/customization/cline-rules) that's always active. Toggle on/off via Cline's Rules panel.

Both are symlinks to the [original ponytail](https://github.com/ponytail/ponytail) repository (included as a git submodule), so there's no duplicate content to maintain.

## Comparison with original ponytail

The [original ponytail](https://github.com/ponytail/ponytail) supports Claude Code, Copilot, Codex CLI, OpenCode, and Gemini CLI. This package is specifically adapted for Cline, using:
- Cline's [Skills API](https://cline.bot/docs/customization/skills) for on-demand loading and slash commands
- Cline's [Rules](https://cline.bot/docs/customization/cline-rules) for persistent always-on behavior
- Cline's `.clinerules/` directory structure

## Updating

```bash
git pull
git submodule update --remote    # pulls latest ponytail
bash install.sh --skill           # re-installs (copies dereferenced files)
```

## License

MIT — see [LICENSE](LICENSE).
# Installation Guide

## Prerequisites

- [Cline](https://cline.bot) installed (CLI, VS Code extension, or JetBrains plugin)
- For skill installation: Cline **Skills** feature enabled (Settings → Features → Enable Skills)

## Option 1: Skill Installation (Recommended)

Skills load on-demand, so ponytail only activates when you ask for it. This is the best option for most users.

### Workspace-level (per project)

```bash
# From your project root
mkdir -p .cline/skills
cp -r /path/to/ponytail-for-cline/.cline/skills/ponytail .cline/skills/
```

### Global-level (all projects)

```bash
# Linux / macOS
mkdir -p ~/.cline/skills
cp -r /path/to/ponytail-for-cline/.cline/skills/ponytail ~/.cline/skills/

# Windows (PowerShell)
mkdir $env:USERPROFILE\.cline\skills -Force
Copy-Item -Recurse ponytail-for-cline\.cline\skills\ponytail $env:USERPROFILE\.cline\skills\
```

### Verify installation

1. Open Cline in your IDE or terminal
2. Click the scale icon at the bottom of the Cline panel (or run `cline` in terminal)
3. Switch to the **Skills** tab
4. You should see `ponytail` listed with description: "Forces the laziest solution that actually works..."
5. Enable it if not already toggled on
6. Try it: type `/ponytail ultra` in the chat

## Option 2: Rules Installation (Always-On)

Rules are always active in every session. Useful if you want ponytail's mindset applied by default.

### Workspace-level (per project)

```bash
# From your project root
cp /path/to/ponytail-for-cline/.clinerules/ponytail.md .clinerules/
```

### Verify installation

1. Open Cline
2. Click the scale icon → **Rules** tab
3. You should see `ponytail` listed
4. Toggle it on/off as needed

## Option 3: AGENTS.md (Cross-Tool Compatible)

Cline also supports the [agents.md](https://agents.md/) standard. Copy ponytail's `AGENTS.md` to your project root for automatic detection:

```bash
cp /path/to/ponytail-for-cline/.clinerules/ponytail.md AGENTS.md
```

This also works with other tools that support the agents.md standard (Claude Code, etc.).

## Comparison Table

| Method | When it activates | Slash commands | Token cost | Best for |
|--------|-------------------|----------------|------------|----------|
| Skill | On demand | `/ponytail lite|full|ultra` | ~100 tokens idle, ~5k when triggered | Most users |
| Rules | Always | No | Always active | Consistent lazy default |
| AGENTS.md | Always (if auto-detected) | No | Always active | Cross-tool setups |

## Troubleshooting

### Skill not showing up

1. Make sure Skills are enabled: Settings → Features → Enable Skills
2. Check the skill directory structure is correct:
   ```
   .cline/skills/ponytail/
   └── SKILL.md
   ```
3. Restart Cline after adding the skill
4. Check Cline's logs for any loading errors

### Rule not activating

1. Verify the file is in the correct location:
   ```
   .clinerules/ponytail.md
   ```
2. Check it's toggled on in the Rules panel
3. Rules in `.clinerules/` are workspace-only — for cross-project use, create a symlink or copy

### Slash commands not working

- `/ponytail lite`, `/ponytail full`, `/ponytail ultra` — set intensity level
- `stop ponytail` or `normal mode` — disable ponytail for the rest of the session
- If the skill isn't activated, first trigger it by mentioning "ponytail" in your prompt, then use slash commands
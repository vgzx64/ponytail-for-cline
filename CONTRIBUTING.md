# Contributing

Thanks for wanting to make ponytail for Cline better!

## How to contribute

1. **Report issues** — Open a GitHub issue for bugs or feature requests
2. **Submit PRs** — Fork the repo, make changes, open a pull request
3. **Share feedback** — Which intensity levels work? What triggers should we add?

## Development

```bash
# Clone
git clone https://github.com/vgzx64/ponytail-for-cline.git
cd ponytail-for-cline

# Test the install script
bash install.sh --skill --global

# Verify
ls -la ~/.cline/skills/ponytail/
```

## Structure

```
ponytail-for-cline/
├── .cline/skills/ponytail/SKILL.md   # Cline skill (on-demand)
├── .clinerules/ponytail.md           # Cline rules (always-on)
├── docs/installation.md              # Installation guide
├── install.sh                        # Install script
├── package.json                      # npm metadata
└── README.md                         # This file
```

## Guidelines

- Keep the SKILL.md under 5k tokens (Cline's skill loading limit)
- Preserve the ladder and core rules — they're what makes ponytail ponytail
- Test the install script on Linux/macOS before submitting
- The `.clinerules/` version should be a strict subset of the skill version
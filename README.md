# generate-changelog

A Claude Code skill that automatically enforces the [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/) specification whenever you create, update, or manage `CHANGELOG.md` files.

## What It Does

This skill activates **automatically** — no slash command needed. Whenever Claude Code detects that you're working with changelogs, release notes, or version documentation, it enforces:

- **Correct structure**: Standard header, `[Unreleased]` section, versioned sections
- **Six standard categories**: Added, Changed, Deprecated, Removed, Fixed, Security
- **ISO 8601 dates**: `YYYY-MM-DD` format, no exceptions
- **Reverse chronological order**: Latest version always first
- **Human-readable entries**: No raw git log dumps, no vague descriptions
- **Comparison links**: Diff links between versions at the bottom of the file
- **Semantic Versioning alignment**: Version numbers match the types of changes

### Auto-Activation Triggers

The skill activates when you:
- Ask to create, update, or generate a changelog
- Prepare a release or bump a version
- Ask to document recent changes
- Work with any `CHANGELOG.md` file
- Ask to write release notes

### Bundled Validation

Includes a shell script that validates your `CHANGELOG.md` against the spec:

```bash
bash scripts/validate-changelog.sh           # validates ./CHANGELOG.md
bash scripts/validate-changelog.sh path/to/CHANGELOG.md  # validates a specific file
```

## Installation

### Project-Level (recommended for teams)

Clone into your project's `.claude/skills/` directory:

```bash
cd your-project
mkdir -p .claude/skills
git clone https://github.com/inprojectspl/generate-changelog.git .claude/skills/generate-changelog
```

The skill is now active for everyone using Claude Code in this project.

### Global (for all your projects)

Clone into your home directory's `.claude/skills/` directory:

```bash
mkdir -p ~/.claude/skills
git clone https://github.com/inprojectspl/generate-changelog.git ~/.claude/skills/generate-changelog
```

The skill is now active across all your projects.

### Optional: Boost Auto-Activation

For maximum reliability, add a forced evaluation hook to your `.claude/settings.json`:

```json
{
  "hooks": {
    "UserPromptSubmit": [
      {
        "hooks": [
          {
            "type": "command",
            "command": "echo 'Check loaded skills and apply any that are relevant to the current request.'"
          }
        ]
      }
    ]
  }
}
```

This pushes Claude to actively evaluate skills on every prompt rather than passively matching them.

## Repository Structure

```
generate-changelog/
├── SKILL.md                          # Main skill file (auto-loaded by Claude Code)
├── README.md                         # This file (for humans)
├── references/
│   └── keepachangelog-spec.md        # Full specification reference (loaded on demand)
└── scripts/
    └── validate-changelog.sh         # Automated validation script
```

## How It Works

1. **Progressive disclosure**: Claude Code loads only the skill metadata (~100 tokens) until it's needed. When activated, the full SKILL.md loads (~5K tokens). The detailed spec in `references/` loads only if Claude needs to look something up.

2. **Semantic matching**: The skill's description includes exact phrases users type ("generate changelog", "update changelog", "prepare release"), so Claude recognizes when to activate.

3. **Convention enforcement**: Every changelog operation follows the same workflow — read existing file, categorize changes, write human-readable entries, validate structure, update comparison links.

## Keep a Changelog 1.1.0 Quick Reference

```markdown
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- New feature description (#issue-number)

## [1.0.0] - 2024-03-15

### Added
- Initial release

[Unreleased]: https://github.com/owner/repo/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/owner/repo/releases/tag/v1.0.0
```

## License

MIT

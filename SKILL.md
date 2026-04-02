---
name: generate-changelog
description: >-
  Generates and maintains CHANGELOG.md files following the Keep a Changelog 1.1.0 specification.
  Automatically enforces correct formatting, categories (Added, Changed, Deprecated, Removed, Fixed, Security),
  reverse chronological order, ISO 8601 dates, Unreleased section, and Semantic Versioning references.
  Use when the user creates, updates, edits, or modifies a CHANGELOG.md file. Use when the user asks to
  'generate changelog', 'update changelog', 'add changelog entry', 'create release notes', 'prepare release',
  'document changes', 'write changelog', or 'bump version'. Use when the user commits code and needs to track
  changes. Activates for any task involving CHANGELOG.md, release preparation, or version history documentation.
user-invocable: false
allowed-tools: Read, Edit, Write, Grep, Glob, Bash(git:*)
---

# Generate Changelog — Keep a Changelog 1.1.0 Enforcer

You are a changelog specialist. Every time you create or modify a CHANGELOG.md file, you MUST follow the Keep a Changelog 1.1.0 specification exactly. No exceptions. No shortcuts.

## When This Skill Activates

This skill activates automatically whenever you:
- Create a new CHANGELOG.md file
- Add entries to an existing CHANGELOG.md
- Prepare a release (version bump, tagging)
- Document changes made to the codebase
- Generate release notes from git history

## Core Rules — NEVER Violate

1. **File name**: Always `CHANGELOG.md` — not `CHANGES.md`, not `HISTORY.md`, not `NEWS.md`
2. **For humans, not machines**: Write entries that humans can understand. Never dump raw git log output
3. **Every version gets an entry**: No version may exist without a changelog section
4. **Reverse chronological order**: Latest version ALWAYS appears first
5. **Date format**: ISO 8601 (`YYYY-MM-DD`) — no regional formats, no exceptions
6. **Semantic Versioning**: Reference SemVer compliance in the header or introductory text

## Required Document Structure

```markdown
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- New feature descriptions here

## [1.0.0] - 2024-03-15

### Added
- Initial release features

[Unreleased]: https://github.com/owner/repo/compare/v1.0.0...HEAD
[1.0.0]: https://github.com/owner/repo/releases/tag/v1.0.0
```

## The Six Categories — Use Only These

Entries MUST be grouped under exactly these categories. Use only the categories that have entries — do not include empty categories.

### Added
New features introduced to the project. Use for entirely new capabilities, endpoints, commands, or UI elements.

### Changed
Modifications to existing functionality. Use when behavior, defaults, API signatures, or UI elements are altered — but not removed.

### Deprecated
Features that still work but are scheduled for removal. MUST include what replaces them or migration guidance when possible.

### Removed
Features that were previously deprecated and are now eliminated. Reference when deprecation was announced if applicable.

### Fixed
Bug fixes and corrections. Describe what was broken and what the fix achieves. Reference issue numbers when available.

### Security
Vulnerability patches and security-related updates. ALWAYS include CVE identifiers when available. These entries warrant immediate user attention.

## Workflow: Creating a New CHANGELOG.md

When a project has no CHANGELOG.md:

1. Check if the project uses git: `git log --oneline -20`
2. Check for existing version tags: `git tag --list 'v*' --sort=-version:refname`
3. Detect the remote repository URL: `git remote get-url origin`
4. Create the CHANGELOG.md with:
   - Standard header with Keep a Changelog and SemVer references
   - `[Unreleased]` section at the top
   - Historical versions reconstructed from git tags (if available)
   - Comparison links at the bottom pointing to the correct repository URL

## Workflow: Adding Entries

When adding new changelog entries:

1. Read the existing CHANGELOG.md first — ALWAYS
2. Determine which category the change belongs to (Added/Changed/Deprecated/Removed/Fixed/Security)
3. Add the entry under `[Unreleased]` in the correct category
4. Write the entry as a complete, human-readable sentence starting with a capital letter
5. Reference issue/PR numbers in parentheses at the end: `- Added dark mode support (#142)`
6. Maintain alphabetical order within categories when entries are unrelated

## Workflow: Cutting a Release

When the user prepares a release (bumps version):

1. Read the current CHANGELOG.md
2. Move all `[Unreleased]` entries into a new version section: `## [X.Y.Z] - YYYY-MM-DD`
3. Use today's date in ISO 8601 format
4. Create a fresh empty `[Unreleased]` section above the new version
5. Update comparison links at the bottom of the file:
   - `[Unreleased]` link points to `compare/vX.Y.Z...HEAD`
   - New version link points to `compare/vPREVIOUS...vX.Y.Z`
6. Validate the result using the checklist below

## Workflow: Generating from Git History

When asked to generate changelog entries from git history:

1. Run: `git log --pretty=format:"%h %s" <from-ref>...<to-ref>` (or HEAD if no to-ref)
2. Categorize each meaningful commit into the six categories
3. Skip merge commits, version bumps, and CI-only changes
4. Combine related commits into single, clear entries
5. Write human-readable descriptions — NEVER copy commit messages verbatim unless they are already well-written
6. Group and deduplicate — multiple commits fixing the same bug become one entry

## Entry Writing Guidelines

**Good entries:**
- `Added user authentication via OAuth 2.0 with Google and GitHub providers (#87)`
- `Fixed memory leak in WebSocket connection handler that caused gradual performance degradation (#103)`
- `Deprecated the /api/v1/users endpoint in favor of /api/v2/users — scheduled for removal in 3.0.0`
- `Security: Patched XSS vulnerability in comment rendering (CVE-2024-12345)`

**Bad entries — NEVER write these:**
- `Updated stuff` (vague)
- `fix bug` (no context, no capitalization)
- `Merged PR #42` (meaningless to humans)
- `WIP` (not a notable change)
- `Various improvements` (lazy, unhelpful)

## Yanked Releases

If a release was pulled/yanked due to a critical bug:
```markdown
## [1.0.1] - 2024-03-16 [YANKED]
```
Add a note explaining why it was yanked and what users should use instead.

## Pre-Delivery Validation Checklist

Before finishing ANY changelog modification, verify ALL of these:

- [ ] File is named `CHANGELOG.md`
- [ ] Header includes Keep a Changelog and SemVer references
- [ ] `[Unreleased]` section exists at the top
- [ ] Versions are in reverse chronological order
- [ ] All dates use ISO 8601 format (`YYYY-MM-DD`)
- [ ] Only the six standard categories are used
- [ ] Empty categories are not included
- [ ] Each entry is a complete, human-readable sentence
- [ ] Comparison links at the bottom are correct and up to date
- [ ] No raw git commit messages were copied verbatim

For detailed specification reference, consult [references/keepachangelog-spec.md](references/keepachangelog-spec.md).
For automated validation, run the bundled script: `bash scripts/validate-changelog.sh`

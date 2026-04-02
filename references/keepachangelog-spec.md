# Keep a Changelog 1.1.0 — Complete Specification Reference

This file contains the full specification details for the Keep a Changelog format.
Claude loads this file only when detailed spec clarification is needed.

## Source

Official specification: https://keepachangelog.com/en/1.1.0/

## Definition

A changelog is a file which contains a curated, chronologically ordered list of notable changes for each version of a project. It is written for humans, not machines.

## Guiding Principles

1. **Changelogs are for humans, not machines.** Every entry must be readable and meaningful to end users, contributors, and maintainers.
2. **There should be an entry for every single version.** No version may exist without a corresponding changelog section.
3. **The same types of changes should be grouped.** Use the six standard categories consistently.
4. **Versions and sections should be linkable.** Use markdown headers and reference-style links.
5. **The latest version comes first.** Reverse chronological order is mandatory.
6. **The release date of each version is displayed.** Dates must be in ISO 8601 format (YYYY-MM-DD).
7. **Mention whether you follow Semantic Versioning.** Reference SemVer in the changelog header.

## The Six Standard Categories

These are the ONLY valid category headers. No additions, no variations, no aliases.

| Category       | When to Use                                                  |
|----------------|--------------------------------------------------------------|
| `Added`        | New features that did not exist before                        |
| `Changed`      | Modifications to existing functionality                       |
| `Deprecated`   | Features marked for future removal (still functional)         |
| `Removed`      | Features that were deprecated and are now gone                |
| `Fixed`        | Bug corrections                                               |
| `Security`     | Vulnerability patches — these warrant immediate attention     |

### Category Rules
- Only include categories that have entries — never include an empty category
- Categories appear in the order listed above within each version section
- Each entry is a bullet point starting with `- ` (hyphen + space)
- Entries should be complete sentences starting with a capital letter

## Document Structure

### Required Header
```markdown
# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).
```

### Unreleased Section
- MUST exist at the top, before any versioned sections
- Tracks changes that have not yet been included in a release
- Format: `## [Unreleased]`

### Version Sections
- Format: `## [VERSION] - YYYY-MM-DD`
- VERSION follows Semantic Versioning: MAJOR.MINOR.PATCH
- Date is ISO 8601: year-month-day with zero-padding (2024-03-05, not 2024-3-5)

### Comparison Links
At the bottom of the file, include reference-style links for diffs:
```markdown
[Unreleased]: https://github.com/owner/repo/compare/v1.1.0...HEAD
[1.1.0]: https://github.com/owner/repo/compare/v1.0.0...v1.1.0
[1.0.0]: https://github.com/owner/repo/releases/tag/v1.0.0
```

## Yanked Releases

Releases pulled due to serious bugs or security issues:
```markdown
## [1.0.1] - 2024-03-16 [YANKED]
```
- Append `[YANKED]` to the version header
- Explain why it was yanked in the section body
- Direct users to the replacement version

## Anti-Patterns — What to Avoid

### 1. Commit Log Dumps
Raw `git log` output is NOT a changelog. Commit messages serve developers; changelogs serve users. Always curate and rewrite.

### 2. Ignoring Deprecations
Breaking changes must be documented as `Deprecated` before being `Removed`. Never skip the deprecation notice.

### 3. Inconsistent Dates
Regional date formats (MM/DD/YYYY, DD.MM.YYYY) create ambiguity. ISO 8601 (YYYY-MM-DD) is the only acceptable format.

### 4. Vague Entries
"Various improvements" and "minor fixes" provide zero value. Every entry must describe a specific, identifiable change.

### 5. Missing Comparison Links
Without comparison links, users cannot quickly see the full diff between versions. Always include them.

## Semantic Versioning Integration

The changelog should reflect SemVer principles:
- **MAJOR** version changes: Look for `Removed` and breaking `Changed` entries
- **MINOR** version changes: Look for `Added` and non-breaking `Changed` entries
- **PATCH** version changes: Look for `Fixed` and `Security` entries

When cutting a release, verify that the version number aligns with the types of changes documented.

## Frequently Asked Questions

### Can I use other category names?
No. The six categories are standardized. Custom categories reduce consistency and interoperability.

### Should I include every single commit?
No. Include only notable changes that affect users, contributors, or the project's public API. Internal refactors, CI tweaks, and merge commits should generally be excluded unless they have user-facing impact.

### What about pre-release versions?
Pre-release versions (e.g., `1.0.0-alpha.1`) follow the same format. They appear in chronological position and should clearly indicate their pre-release status.

### How do I handle monorepos?
Each package can have its own CHANGELOG.md, or use a single root changelog with clear package prefixes in entries.

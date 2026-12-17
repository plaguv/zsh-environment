---
name: update-changelog
description: Update an existing CHANGELOG.md from Git history, correct entries, or move unreleased changes into a release.
---

## Establish the update range

Read `CHANGELOG.md` at the session root and run `git rev-parse --show-toplevel`
there. Outside a Git worktree, explain that Git history is unavailable and
stop without editing. If the file is missing or blank, use `create-changelog`
instead.

Match existing releases to project tags or release commits reachable from
`HEAD`. Review `git log <last-recorded-release>..HEAD` for this project.
If there has never been a release, review all available commits. For a
historical correction, inspect only the affected release range. If a release
boundary is unclear, report the gap rather than guessing.

## Update the entries

Follow [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/).

- Compare commits with existing notes. Use `git show` to clarify intent.
  Write one concise English bullet per notable outcome. Combine related
  commits, omit routine noise and fully reverted work, and exclude uncommitted
  changes. Highlight breaking changes and required user actions.
- Keep `## [Unreleased]` first. Use only relevant `###` headings in order:
  `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security`.
- For each confirmed or explicitly requested release, move only its changes
  into `## [version] - YYYY-MM-DD`, newest first. Keep later changes under
  `Unreleased`. Update comparison links when the remote and refs are known.
- Follow the established versioning scheme and check the root module's
  declared version. Flag discrepancies without renumbering releases or
  changing build files. A build version alone does not establish a release.
- Preserve unrelated edits and historical entries. Avoid duplicates and
  leave the file untouched if it is already current.

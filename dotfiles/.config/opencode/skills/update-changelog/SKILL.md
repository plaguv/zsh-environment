---
name: update-changelog
description: Update an existing CHANGELOG.md from Git history, correct entries, or move unreleased changes into a release.
---

## Establish the update range

Read `CHANGELOG.md` at the session root and run `git rev-parse --show-toplevel`
there. Outside a Git worktree, explain that Git history is unavailable and
stop without editing. If the file is missing or blank, use `create-changelog`
instead.

Match existing releases to project tags from `git tag --merged HEAD`.
Review `git log <previous-tag>..<release-tag>` for each missing release,
`git log <first-tag>` for the first, and `git log <latest-tag>..HEAD` for
pending changes. With no releases, review all available project commits.
For a historical correction, inspect only the affected range. If an existing
release lacks a matching tag, preserve it and report the uncertain boundary
rather than reclassifying its changes.

## Update the entries

Follow [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/).

- Compare commits with existing notes. Use `git show` to clarify intent.
  Write one concise English bullet per notable outcome. Combine related
  commits, omit routine noise and fully reverted work, and exclude uncommitted
  changes. Highlight breaking changes and required user actions.
- Keep `## [Unreleased]` first. Use only relevant `###` headings in order:
  `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security`.
- Require a matching tag before moving changes out of `Unreleased`. If a
  requested tag is missing, report it and leave the changes pending. Do not
  create tags. Keep later commits under `Unreleased`.
- List releases newest first. Format each release heading as
  `## 0.1.0 [#a1b2c3d] - YYYY-MM-DD`. Use the tagged commit's short hash from
  `git rev-parse --short "refs/tags/<tag>^{commit}"` instead of a remote URL.
  Preserve existing release dates.
- Require [Semantic Versioning 2.0.0](https://semver.org/) for new entries.
  Accept initial development versions such as `0.9.4` and `0.15.1`. Treat a
  leading `v` in a Git tag as a tag prefix. Check the root module's declared
  version and flag discrepancies without renumbering releases or changing
  build files. A build version alone does not establish a release.
- Preserve unrelated edits and historical entries. Avoid duplicates and
  leave the file untouched if it is already current.

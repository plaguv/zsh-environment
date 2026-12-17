---
name: create-changelog
description: Initialize a missing or empty CHANGELOG.md from Git history and establish the project's versioning conventions.
---

## Locate the changelog

Check `CHANGELOG.md` at the session root and run `git rev-parse --show-toplevel`
there. Outside a Git worktree, report whether the file exists and stop without
editing. If the file contains more than whitespace, use `update-changelog`
instead.

Start the file with `# Changelog` and a short introduction linking
to [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/) and the
applicable versioning standard. Follow that format for all edits.

## Determine the version

- Use the root module's declared project version, for example the effective
  `project.version` in `pom.xml` or `version` in `package.json`. Ignore
  dependency and tool versions. If the version departs from
  [Semantic Versioning](https://semver.org/), keep it verbatim and briefly
  flag the discrepancy to the user without claiming SemVer compliance.
- Without a declared version, follow existing project release tags.
  For an otherwise unversioned utility or dotfiles
  repository, adopt [ZeroVer](https://0ver.org/): keep the major number
  at zero and use `0.1.0` as the default first release target.
- A target version is not proof of release. If still pending, mention it
  under `## [Unreleased]`. Only create a dated release for a verified release
  or an explicit release request. Never guess dates or bump build versions.

## Curate entries from Git history

1. Check project release tags reachable from `HEAD`. Cover each confirmed release using
   `git log <previous>..<release>` and `git log <first-release>` for the first.
   For pending changes, review `git log <latest-release>..HEAD`, or all of
   `git log HEAD` if no releases exist. Limit history to the session project.
   If there are no commits, leave `Unreleased` without change bullets.
2. Inspect unclear commits with `git show`. Summarize the net effect in
   concise English, one bullet per notable change. Combine related commits,
   omit fully reverted work and routine noise, and exclude uncommitted edits.
   Make breaking changes and required user actions explicit.
3. Keep `## [Unreleased]` first, then `## [version] - YYYY-MM-DD` sections
   newest first. Use only relevant `###` headings in this order: `Added`,
   `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security`. Maintain release
   and comparison links when the remote and refs are known.
4. Check that each change appears once in the correct release. Report gaps
   in the available history rather than guessing.

---
name: create-changelog
description: Initialize a missing or empty CHANGELOG.md from Git history using Keep a Changelog and Semantic Versioning.
---

## Locate the changelog

Check `CHANGELOG.md` at the session root and run `git rev-parse --show-toplevel`
there. Outside a Git worktree, report whether the file exists and stop without
editing. If the file contains more than whitespace, use `update-changelog`
instead.

Start the file with `# Changelog` and a short introduction linking
to [Keep a Changelog 1.1.0](https://keepachangelog.com/en/1.1.0/) and
[Semantic Versioning 2.0.0](https://semver.org/).

## Determine the version

- Use SemVer for every project. Initial development versions such as `0.9.4`
  and `0.15.1` are valid. Treat a leading `v` in a Git tag as a tag prefix.
- Use the root module's declared project version, for example the effective
  `project.version` in `pom.xml` or `version` in `package.json`. Ignore
  dependency and tool versions. Report non-SemVer versions to the user
  instead of publishing them or inventing replacements.
- Without a declared version, follow existing project release tags.
  If neither exists, suggest `0.1.0` as the first release target.
- Require a matching Git tag for every release, including the first. Check
  `git tag --merged HEAD` for project release tags. Keep untagged work under
  `## [Unreleased]` and mention any pending target there. Report missing
  release tags. Never guess dates, create tags, or bump build versions.

## Curate entries from Git history

1. Use `git log <previous-tag>..<release-tag>` for each release and
   `git log <first-tag>` for the first.
   For pending changes, review `git log <latest-release>..HEAD`, or all of
   `git log HEAD` if no releases exist. Limit history to the session project.
   If there are no commits, leave `Unreleased` without change bullets.
2. Inspect unclear commits with `git show`. Summarize the net effect in
   concise English, one bullet per notable change. Combine related commits,
   omit fully reverted work and routine noise, and exclude uncommitted edits.
   Make breaking changes and required user actions explicit.
3. Keep `## [Unreleased]` first, then tagged releases newest first. Format
   each release as `## 0.1.0 [#a1b2c3d] - YYYY-MM-DD`. Use the tagged commit's
   short hash from `git rev-parse --short "refs/tags/<tag>^{commit}"`, without
   remote URLs. Use only relevant `###` headings in order:
   `Added`, `Changed`, `Deprecated`, `Removed`, `Fixed`, `Security`.
4. Check that each change appears once in the correct release. Report gaps
   in the available history rather than guessing.

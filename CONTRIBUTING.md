# Contributing to Ballerina Nutcracker

Ballerina Nutcracker is a native Ballerina compiler and interpreter written in Go. It is licensed under the [Apache License](https://www.apache.org/licenses/LICENSE-2.0) and is part of the Ballerina ecosystem.

We appreciate your help!

- [Get started](#get-started)
- [Build the source code](#build-the-source-code)
- [Submit your contribution](#submit-your-contribution)
- [Propose changes](#propose-changes)

## Get started

- Read the [Code of Conduct](CODE_OF_CONDUCT.md).
- Install the repository's commit and push checks with `make install-hooks` after cloning. The commit hook needs `golangci-lint`; see [Git hooks](doc/guides/DEVELOPING.md#git-hooks).
- Join the [Ballerina community](https://ballerina.io/community/).
- Submitting a bug is just as important as contributing code. [Report an issue](https://github.com/ballerina-nutcracker/ballerina/issues) in this repo.
- Start with GitHub issues labeled `good first issue`. Use comments on the issue to indicate that you will be working on it and get guidance.

## Build the source code

- Ensure you have [Go 1.27 or later](https://go.dev/dl/) and Python 3 (required by the development scripts and Git hooks).
- Release build: `go build -o bal ./cli/cmd`
- Debug build (enables profiling): `go build -tags debug -o bal-debug ./cli/cmd`

See [doc/guides/DEVELOPING.md](doc/guides/DEVELOPING.md) for more details on debugging, running corpus tests, linting, and profiling, and [doc/guides/ARCHITECTURE.md](doc/guides/ARCHITECTURE.md) for how the code is organized.

## Submit your contribution

1. Make your changes in the source code.
2. Add or update tests as needed. Prefer [corpus tests](.agents/skills/manage-corpus-tests/SKILL.md) for interpreter stages; use `-update` to refresh expected output when appropriate.
3. Commit and push to your fork, then open a Pull Request (PR).

   **Commit message guidelines:**

   This repo allows merge commit, squash, and rebase merges, so every commit
   you push can end up in the `main` history as-is. Because of that, the PR
   title **and every non-merge commit subject** must follow [Conventional Commits](https://www.conventionalcommits.org/en/v1.0.0/):

   ```text
   <type>(<optional scope>): <description>
   ```

   For example, `fix(ast): recover missing identifier nodes`.

   The [Lint PR](.github/workflows/lint-pr.yml) workflow and the commit hook enforce these rules:

   - `type` is one of: `feat`, `fix`, `build`, `chore`, `ci`, `docs`, `style`, `refactor`, `perf`, `test`, `revert`
   - `description` starts with a lowercase letter
   - The subject line is at most 72 characters

   Check a subject or PR title yourself with `python3 .github/scripts/validate_commits.py "<subject>"`.

   These conventions are not checked automatically:

   - `scope` is usually the affected package (e.g., `ast`, `cli`, `http`, `semantics`)
   - `description` uses the imperative mood (e.g., "add X" not "added X") and does not end with a period
   - Keep the subject line under ~50 characters where practical
   - Separate subject from body with a blank line and wrap the body at 72 characters
   - Use the body to explain what and why vs. how

4. If prompted, accept the Contributor License Agreement (CLA) when submitting your first PR.

## Propose changes

Start the discussion on the [Ballerina Discord](https://discord.gg/ballerinalang). For substantial changes, you may be asked to open a GitHub issue (e.g., labeled as a proposal) to continue the discussion.

---
name: lint-setup
description: Use when you need to understand and modify the current lint setup
---

# Lint setup

Start with `python3 .github/scripts/check_lint_configs.py --tiers`, then read the configs involved (a module's `.golangci.yml` is often a symlink into `.golangci/`) and the `lint*` targets in the `Makefile`, which run the custom checks `--tiers` does not list.

## Policy

- When asked to add a lint to a module, ask whether it goes to the whole tier or to a new tier.
- Unless explicitly told to, never change the tier hierarchy, demote a module, disable a lint or add a suppression. Fix findings without changing intended behaviour.
- A tier is a minimum. Keep a module's extra checks when promoting it or aligning configs.
- A custom lint's message must say what is wrong and how to fix it; don't describe individual lints here.
- `gochecksumtype` counts the private AST bases as variants because they carry the sum-type marker, but other packages cannot name them; hence the exclusion in the configs. Don't widen it, export the bases or aliases of them, or move the marker to each implementation. List the concrete types in the switch.

## Changing the setup

Configs do not inherit: repeat a shared setting in every config it applies to. Keep the configs, symlinks, checker constants, checker tests and `Makefile` targets consistent.

Validate with the changed config and module:

```sh
golangci-lint config verify --config .golangci/strict.yml
python3 .github/scripts/test_check_lint_configs.py
make lint-configs
make lint-module/runtime
make -j4 lint
```

After changing a custom check, also run its Go tests under `compiler-tools/`. `make lint-configs` proves only that the required linters are active, not that the source passes them; report the two results separately.

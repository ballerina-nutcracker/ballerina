---
name: manage-ls-fixtures
description: Create or update LS tests under ls/corpus (JSON configs, Go tests, transcripts) and run the LS verification gates. Use when LS test scenarios must be added, updated, or re-goldened.
---

Read `## Testing` in `ls/AGENTS.md` first. It defines when to use each kind of test and the format; this skill is the procedure.

## Adding a scenario

1. Choose the kind with `## Testing`, and put it here:
   - Config, completion: `ls/corpus/completion/testdata/config/<scenario>.json`, or `snippet-config/` if it needs snippet support. `source` is relative to `completion/testdata/`.
   - Config, signature help: `ls/corpus/signature/testdata/config/<scenario>.signatureHelp.json`. `source` is relative to `signature/testdata/`.
   - Go test: `ls/corpus/sequence_test.go`.
   - Transcript: `ls/corpus/<feature>/testdata/<scenario>.json`.
2. Test one behavior, and name the scenario for it (`overlay-over-disk`).
3. Drive the scenario through real LSP messages to a real server.

## Updating goldens

For a new config, start with `"items": []` (completion) or `"expected": [null]` (signature help), then run its update command:

```
go test ./ls/corpus -run 'TestSingleRequestCompletionConfigs/<scenario>.json' -update
go test ./ls/corpus -run 'TestSignatureConfigs/<scenario>.signatureHelp.json' -update
go test ./ls/corpus -run 'TestCorpus/<feature>/testdata/<scenario>.json' -update
```

- After an update, check `git diff`: only the scenarios you touched change, and each new result is correct.
- If a result is wrong, fix the server and keep the golden as the record of correct behavior.

## Gates — all three before declaring green

```
go test ./ls/...
go build ./...
go vet ./ls/...
```

## Drivers

- Configs: `completion_config_test.go` and `signature_test.go`.
- Transcripts: `TestCorpus` in `corpus_test.go`.

All are in `ls/corpus/`. Extend a driver only when no config, Go test, or transcript can express the scenario.

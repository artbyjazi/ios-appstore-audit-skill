# Tests

Two throwaway fixture projects and a smoke-test runner. Neither fixture builds —
they exist so the scan scripts have something to match against.

```bash
bash tests/run_tests.sh
```

- **`fixture-bad/`** — deliberately non-compliant. Every scan should fire on it.
  Do not copy anything from it into a real app.
- **`fixture-clean/`** — the same features done correctly. Guards against false
  positives: it must produce **no** HARD BLOCK or LIKELY REJECTION findings.
- **`fixture-badmanifest/`** — a `PrivacyInfo.xcprivacy` that exists but declares
  a reason code belonging to a different category (ITMS-91055). Separate from
  `fixture-bad`, which deliberately has no manifest at all.

## Adding a rejection pattern

1. Add the trigger to `fixture-bad/`.
2. Add the same feature done *correctly* to `fixture-clean/` — a check that only
   fires is half a check.
3. Add the detection to the relevant `scan_*.sh`.
4. Add an `expect` line to `run_tests.sh`.
5. Run `bash tests/run_tests.sh` — the bad fixture must fire, the clean one must
   stay silent.

See [CONTRIBUTING.md](../CONTRIBUTING.md).

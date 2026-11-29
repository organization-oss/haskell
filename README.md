# haskell

Small GHC reference library and assertion-based test harness.

## Layout

| Path | Holds |
| --- | --- |
| `src/Lib.hs` | library |
| `src/Main.hs` | example executable |
| `tests/Spec.hs` | assertions |
| `docs/` | usage notes |

## Validation

```bash
bash infra/scripts/ci.sh
```

## Rules

- Public reference only.
- GHC with `-Wall`; no runtime network access.
- Build output is generated, never committed.

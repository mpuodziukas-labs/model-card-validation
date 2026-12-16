# SPEC: model-card-validation

Shows that a hand-written contract blocks malformed eval receipts and that the card and report numbers trace back to the receipts, all on synthetic data.

| Claim | Check |
|---|---|
| The contract, card, report, verdict and traceability tests pass | `make test` |
| Each of 7 single-line source edits makes the tests fail | `make mutants` |
| Seeded data and sample output regenerate byte for byte | `make regen` |
| The selftest catches 4 planted defects and keeps the clean control clean | `PYTHONPATH=src python3 -P -m mcv selftest` |
| Two generation runs are byte-identical and SYN-B exits 1 | `bash scripts/verify.sh` |

Out of scope: real models, real receipts, any regulatory attestation.

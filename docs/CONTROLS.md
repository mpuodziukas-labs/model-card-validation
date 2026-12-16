# Controls

This is a control template, not an operating control. Each row names a NIST control this repo supports and the command that shows it. "Supports" means the repo is evidence toward the control. It does not mean that any system has put the control in place or that the control works there.

<!-- controls:begin sha=25488f87 -->
| framework | control | control title | what this repo does | proving command |
|---|---|---|---|---|
| NIST AI RMF 1.0 | MEASURE 2.1 | AI systems evaluated for trustworthy characteristics | Runs the contract, card, report, verdict and traceability tests. | `make test` |
| NIST SP 800-53 Rev 5 | SA-11(7) | Verify Scope of Testing and Evaluation | Applies seven single-line source edits and requires the tests to fail on each. | `make mutants` |
| NIST SP 800-53 Rev 5 | SI-7 | Software, Firmware, and Information Integrity | Regenerates seeded data and sample output byte for byte. | `make regen` |
| NIST SSDF (SP 800-218) | PW.8 | Test Executable Code to Identify Vulnerabilities | Runs the contract, card, report, verdict and traceability tests. | `make test` |
| NIST AI RMF 1.0 | MEASURE 2.7 | AI systems evaluated for trustworthy characteristics | Checks two generation runs are byte-identical and that SYN-B exits 1. | `bash scripts/verify.sh` |
<!-- controls:end -->

The OSCAL file [controls/assessment-results.json](controls/assessment-results.json) also holds the 4 SP 800-53 and AI RMF rows. The receipts-to-oscal tool wrote it in OSCAL 1.1.x from one run of each command. It leaves out the CSF 2.0, SSDF and AI 600-1 rows, because the tool reads only SP 800-53 and AI RMF ids. A script writes this page. To change it, edit the row source and rebuild.

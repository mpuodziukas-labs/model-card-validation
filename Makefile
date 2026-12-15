# prevents: a repo with no single test, mutation and regen entry point
PYTHON ?= python3
export PYTHONDONTWRITEBYTECODE = 1
export PYTHONPATH = src

.PHONY: test mutants regen

test:
	$(PYTHON) -P -m pytest -q

mutants:
	/usr/bin/python3 -I scripts/mutants.py

regen:
	$(PYTHON) -P scripts/gen_data.py
	$(PYTHON) -P -m mcv generate --receipts data/receipts.json --manifest data/manifest.csv --policy policy.json --system SYN-A --out samples
	$(PYTHON) -P -m mcv generate --receipts data/receipts.json --manifest data/manifest.csv --policy policy.json --system SYN-C --out samples

.PHONY: selftest
selftest: mutants  ## planted-bug run: every planted bug must be caught

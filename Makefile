.PHONY:
finalize: doctoc generate

.PHONY:
doctoc:
	doctoc --title "### 目次" .

.PHONY:
generate:
	python3 gen.py

.PHONY:
preview:
	python3 -m grip . 0.0.0.0


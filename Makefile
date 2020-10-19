.PHONY:
finalize: doctoc generate

.PHONY:
doctoc:
	doctoc --title "### 目次" .

.PHONY:
generate:
	python3 gen.py


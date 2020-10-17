.PHONY:
.PHONY:
doctoc:
	doctoc --title "### 目次" .

.PHONY:
generate-sidebar:
	python3 gen_sidebar.py


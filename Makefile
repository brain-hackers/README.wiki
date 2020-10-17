.PHONY:
install-dependency:
	npm install -g doctoc
	pip3 install -r requirements.txt

.PHONY:
doctoc:
	doctoc --title "### 目次" .

.PHONY:
generate-sidebar:
	python3 generate_toc.py


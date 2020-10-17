.PHONY:
install-dependency:
	npm install -g doctoc

.PHONY:
doctoc:
	doctoc --title "### 目次" .

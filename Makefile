.PHONY: clean clean-test clean-pyc clean-build docs help
.DEFAULT_GOAL := help

define BROWSER_PYSCRIPT
import os, webbrowser, sys

from urllib.request import pathname2url

webbrowser.open("file://" + pathname2url(os.path.abspath(sys.argv[1])))
endef
export BROWSER_PYSCRIPT

define PRINT_HELP_PYSCRIPT
import re, sys

for line in sys.stdin:
	match = re.match(r'^([a-zA-Z_-]+):.*?## (.*)$$', line)
	if match:
		target, help = match.groups()
		print("%-20s %s" % (target, help))
endef
export PRINT_HELP_PYSCRIPT

BROWSER := python -c "$$BROWSER_PYSCRIPT"

help:
	@python -c "$$PRINT_HELP_PYSCRIPT" < $(MAKEFILE_LIST)

clean: ## remove build artifacts
	rm -rf kosmos/

docs: clean ## generate Sphinx HTML documentation, including API docs
	sphinx-build -b html docs/ kosmos

viewdocs:
	$(BROWSER) kosmos/index.html

# The web server has to be able to read the files. New files in a project folder on
# the cluster are only readable for the owner and the group.
uploaddocs: docs # Compile the docs
	chmod -R u=rwX,go=rX kosmos
	rsync -avh kosmos/* docs@aiforoncology.nl:/var/www/html/docs/kosmos --delete

servedocs: docs ## compile the docs watching for changes
	watchmedo shell-command -p '*.rst' -c '$(MAKE) -C docs html' -R -D .

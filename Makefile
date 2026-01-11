PYTHON_INTERPRETER=python3
VENV_PATH=.venv
PYTHON_BIN=$(VENV_PATH)/bin/python
PIP=$(VENV_PATH)/bin/pip
COOKIECUTTER=$(VENV_PATH)/bin/cookiecutter

DIST_DIR=dist

help:
	@echo "Please use 'make <target>' where <target> is one of"
	@echo
	@echo "  install             -- to install this project with virtualenv and Pip"
	@echo ""
	@echo "  clean               -- to clean EVERYTHING (Warning) expect distributable project directories"
	@echo "  clean-pycache       -- to remove all __pycache__, this is recursive from current directory"
	@echo "  clean-install       -- to clean Python side installation"
	@echo "  clean-dist          -- to clean distributable project directories"
	@echo
	@echo "  project             -- to cook a delicious audit"
	@echo

clean-pycache:
	rm -Rf .pytest_cache
	find . -type d -name "__pycache__"|xargs rm -Rf
	find . -name "*\.pyc"|xargs rm -f
.PHONY: clean-pycache

clean-install:
	rm -Rf $(VENV_PATH)
.PHONY: clean-install

clean-dist:
	rm -Rf $(DIST_DIR)
	mkdir -p $(DIST_DIR)
.PHONY: clean-dist

clean: clean-install clean-pycache
.PHONY: clean

venv:
	virtualenv -p $(PYTHON_INTERPRETER) $(VENV_PATH)
.PHONY: venv

install: venv
	$(PIP) install -r requirements.txt
	mkdir -p $(DIST_DIR)
.PHONY: install

project:
	$(COOKIECUTTER) -o dist/ cookie-template
.PHONY: project

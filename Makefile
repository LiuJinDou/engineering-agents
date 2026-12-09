SHELL := /bin/bash

PREFIX ?= $(HOME)/.local
BINDIR ?= $(PREFIX)/bin

.PHONY: pi-agent uninstall-pi-agent

## Install the global pi-agent user command into ~/.local/bin.
pi-agent:
	@command -v pi >/dev/null 2>&1 || { echo "Error: pi is not installed or not in PATH." >&2; exit 1; }
	@mkdir -p "$(BINDIR)"
	@chmod +x "$(CURDIR)/bin/pi-agent"
	@ln -sfn "$(CURDIR)/bin/pi-agent" "$(BINDIR)/pi-agent"
	@echo "Installed: $(BINDIR)/pi-agent"
	@if [[ ":$$PATH:" == *":$(BINDIR):"* ]]; then \
		echo "Ready. Run: pi-agent"; \
	else \
		echo "NOTE: $(BINDIR) is not currently in PATH."; \
		echo "For this shell only, run: export PATH=\"$(BINDIR):$$PATH\""; \
		echo "No shell startup files were modified."; \
	fi

## Remove the installed pi-agent command.
uninstall-pi-agent:
	@rm -f "$(BINDIR)/pi-agent"
	@echo "Removed: $(BINDIR)/pi-agent"

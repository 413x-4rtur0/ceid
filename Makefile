# Developer entry points — `make` lists them. CI runs `make check`.
SHELL := /bin/bash
.DEFAULT_GOAL := help
.PHONY: help check docs-check lint test sprint adr release

help: ## list the targets
	@awk -F':.*## ' '/^[a-z-]+:.*## /{printf "  %-11s %s\n", $$1, $$2}' $(MAKEFILE_LIST)

check: docs-check lint test ## everything CI runs (quality gate G2)

docs-check: ## controlled documents: headers, unique ids, register (ISO 9001 7.5)
	@scripts/check-docs.sh

lint: ## shellcheck every shell script; add the project's linters here
	@files="$$(find . -type f -name '*.sh' -not -path './.git/*' | sort)"; \
	if [ -z "$$files" ]; then echo "lint: no shell scripts"; \
	elif command -v shellcheck >/dev/null; then shellcheck -S warning $$files && echo "lint: ok"; \
	else echo "lint: shellcheck is not installed - skipped here, CI runs it"; fi

test: ## tests/run.sh and every tests/**/test-*.sh; add the project's test runner here
	@n=0; for t in tests/run.sh $$(find tests -type f -name 'test-*.sh' | sort); do \
		[ -f "$$t" ] || continue; echo "== $$t"; bash "$$t" || exit 1; n=$$((n+1)); \
	done; if [ "$$n" = 0 ]; then echo "test: no test suites yet"; else echo "test: $$n suite(s) passed"; fi

sprint: ## open the next Sprint records (N=7 for a given number)
	@scripts/new-sprint.sh $$N

adr: ## new Architecture Decision Record: make adr T="Decision title"
	@scripts/new-adr.sh "$$T"

release: ## check the release checklist and tag: make release V=1.2.0
	@scripts/release.sh "$$V"

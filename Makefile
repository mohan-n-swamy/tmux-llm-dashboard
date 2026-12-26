.PHONY: start test

start: .env
	@tmp_home=$$(mktemp -d "$(CURDIR)/.tmp-home.XXXXXX"); \
	trap 'rm -rf "$$tmp_home"' EXIT; \
	HOME="$$tmp_home" MMS_STATE_DIR="$(CURDIR)/.state" bash ./install.sh >/dev/null; \
	bash helpers/demo-preview.sh; \
	bash tests/smoke.sh

test:
	bash tests/smoke.sh

.env:
	cp .env.example .env

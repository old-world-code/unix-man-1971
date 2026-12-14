MANUAL := UNIX_ProgrammersManual_Nov71.pdf
MANUAL_URL := https://www.tuhs.org/Archive/Distributions/Research/Dennis_v1/$(MANUAL)
MANUAL_SHA256 := 61f23fbf8dec78ae0d3cd901b072ed8293b15947b4d8fb36591600732deec202

.PHONY: all
all: pdf/$(MANUAL)

pdf/$(MANUAL):
	@set -eu; \
	mkdir -p pdf; \
	download=$$(mktemp pdf/.manual.XXXXXXXX); \
	trap 'rm -f "$$download"' EXIT; \
	curl --fail --location --silent --show-error '$(MANUAL_URL)' -o "$$download"; \
	checksum=$$(sha256sum "$$download"); \
	if [ "$${checksum%% *}" != '$(MANUAL_SHA256)' ]; then \
		printf '%s\n' 'Manual checksum mismatch.' >&2; exit 1; \
	fi; \
	mv "$$download" "$@"


.PHONY: db
db: ; @cat -- README.md

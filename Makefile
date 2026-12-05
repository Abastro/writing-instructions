# Build one ZIP per skill in dist/ for upload to claude.ai.
# claude.ai expects the skill folder itself at the top level of the archive.

SKILLS := $(notdir $(wildcard skills/*))
ZIPS := $(SKILLS:%=dist/%.zip)

.PHONY: all clean

all: $(ZIPS)

.SECONDEXPANSION:
dist/%.zip: $$(shell find skills/% -type f)
	@mkdir -p dist
	rm -f $@
	cd skills && zip -qr ../$@ $*

clean:
	rm -rf dist

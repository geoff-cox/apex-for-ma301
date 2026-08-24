# Convenience wrappers around the PreTeXt CLI.
# Target names come from project.ptx — read it before adding rules here.

PRETEXT = pretext build

.PHONY: all homepage key book deploys clean

# Default: both flavours of the deployed document
all: homepage key

# Student copy (output/stu)
homepage:
	$(PRETEXT) homepage

# Instructor key (output/key) -- same source, key publication file
key:
	$(PRETEXT) key

# Coursebook (output/book); the target is named `text` in project.ptx
book:
	$(PRETEXT) text

# Exactly what CI builds for GitHub Pages (targets with a deploy-dir)
deploys:
	pretext build --deploys

clean:
	rm -rf output/ logs/

# Convert all .md files to .html (Markdown to HTML)
# Requires package 'discount' on Debian/Ubuntu.

MARKDOWN=markdown
MDARGS=-f links,image,html,nostrict,header,toc,superscript,divquote,alphalist,definitionlist,footnote,autolink
GITHUBIFY=./bin/githubify-html.zsh
RM=rm

.PHONY: clean

all: $(patsubst %.md,%.html,$(wildcard *.md))
%.html: %.md
	$(MARKDOWN) $(MDARGS) $< > $@
	$(GITHUBIFY) $@

clean:
	$(RM) -f $(patsubst %.md,%.html,$(wildcard *.md))

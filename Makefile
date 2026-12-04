-include local.mk
NAME ?= resume

.PHONY: build watch md plain

build:
	typst compile main.typ $(NAME).pdf
	typst compile --input lang=en main.typ $(NAME)_en.pdf

md:
	typst compile --features html -f html main.typ - | pandoc -f html -t gfm-raw_html-pipe_tables --wrap=none -o $(NAME).md
	typst compile --features html -f html --input lang=en main.typ - | pandoc -f html -t gfm-raw_html-pipe_tables --wrap=none -o $(NAME)_en.md

plain:
	typst compile --features html -f html main.typ - | pandoc -f html -t gfm-raw_html-pipe_tables+hard_line_breaks --wrap=none --lua-filter=plain-md.lua -o $(NAME)_plain.md
	typst compile --features html -f html --input lang=en main.typ - | pandoc -f html -t gfm-raw_html-pipe_tables+hard_line_breaks --wrap=none --lua-filter=plain-md.lua -o $(NAME)_en_plain.md

watch:
	typst watch main.typ $(NAME).pdf &
	typst watch --input lang=en main.typ $(NAME)_en.pdf

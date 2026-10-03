-include local.mk
NAME ?= resume

.PHONY: build watch

build:
	typst compile main.typ $(NAME).pdf

watch:
	typst watch main.typ $(NAME).pdf

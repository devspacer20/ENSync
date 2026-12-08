NPM ?= npm

.PHONY: all build test clean format help

all: build

build:
	$(NPM) install
	$(NPM) run build

test:
	$(NPM) test

clean:
	rm -rf node_modules

format:
	@echo "TODO: run a JavaScript formatter (e.g. Prettier) over src/ and tests/"

help:
	@echo "Targets: all, build, test, clean, format"

CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara3318-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara3318 demo
grafico:
	./bin/ara3318 grafico assets/grafico.svg
serve:
	./bin/ara3318 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara3318 demo
	./bin/ara3318 grafico /tmp/ara3318-grafico.svg
	diff assets/grafico.svg /tmp/ara3318-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara3318-bin
clean:
	rm -f bin/ara3318-bin

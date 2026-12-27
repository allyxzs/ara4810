CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4810-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4810 demo
grafico:
	./bin/ara4810 grafico assets/grafico.svg
serve:
	./bin/ara4810 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4810 demo
	./bin/ara4810 grafico /tmp/ara4810-grafico.svg
	diff assets/grafico.svg /tmp/ara4810-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4810-bin
clean:
	rm -f bin/ara4810-bin

CRYSTAL ?= crystal
.PHONY: build test demo grafico serve assets check clean
build:
	$(CRYSTAL) build src/main.cr -o bin/ara4191-bin
test:
	$(CRYSTAL) spec
demo:
	./bin/ara4191 demo
grafico:
	./bin/ara4191 grafico assets/grafico.svg
serve:
	./bin/ara4191 serve
assets:
	python3 tools/make_assets.py
check:
	$(CRYSTAL) tool format --check src spec
	$(CRYSTAL) spec
	./bin/ara4191 demo
	./bin/ara4191 grafico /tmp/ara4191-grafico.svg
	diff assets/grafico.svg /tmp/ara4191-grafico.svg
	$(CRYSTAL) build src/main.cr -o /tmp/ara4191-bin
clean:
	rm -f bin/ara4191-bin

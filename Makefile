PDF     = output/main.pdf
TEXFILE = main.tex
CLS     = cv.cls

.PHONY: all clean watch

all: $(PDF)

$(PDF): $(TEXFILE) $(CLS)
	mkdir -p output
	xelatex -output-directory=output $(TEXFILE)
	xelatex -output-directory=output $(TEXFILE)

clean:
	rm -rf output/

watch:
	while inotifywait -e modify $(TEXFILE) $(CLS); do make all; done

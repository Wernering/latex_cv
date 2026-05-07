PDFDIR  = pdf
TMPDIR  = .build
CLS     = cv.cls

PDF_EN     = $(PDFDIR)/cv_en.pdf
PDF_ES     = $(PDFDIR)/cv_es.pdf
PDF_ATS_EN = $(PDFDIR)/cv_ats_en.pdf
PDF_ATS_ES = $(PDFDIR)/cv_ats_es.pdf

TEX_EN     = main_en.tex
TEX_ES     = main_es.tex
TEX_ATS_EN = ats_en.tex
TEX_ATS_ES = ats_es.tex

.PHONY: all en es ats ats-en ats-es clean watch

all: $(PDF_EN) $(PDF_ES) $(PDF_ATS_EN) $(PDF_ATS_ES)

en: $(PDF_EN)
es: $(PDF_ES)
ats: $(PDF_ATS_EN) $(PDF_ATS_ES)
ats-en: $(PDF_ATS_EN)
ats-es: $(PDF_ATS_ES)

$(PDF_EN): $(TEX_EN) $(CLS)
	mkdir -p $(PDFDIR) $(TMPDIR)
	xelatex -output-directory=$(TMPDIR) $(TEX_EN)
	xelatex -output-directory=$(TMPDIR) $(TEX_EN)
	mv $(TMPDIR)/main_en.pdf $(PDF_EN)

$(PDF_ES): $(TEX_ES) $(CLS)
	mkdir -p $(PDFDIR) $(TMPDIR)
	xelatex -output-directory=$(TMPDIR) $(TEX_ES)
	xelatex -output-directory=$(TMPDIR) $(TEX_ES)
	mv $(TMPDIR)/main_es.pdf $(PDF_ES)

$(PDF_ATS_EN): $(TEX_ATS_EN)
	mkdir -p $(PDFDIR) $(TMPDIR)
	pdflatex -output-directory=$(TMPDIR) $(TEX_ATS_EN)
	pdflatex -output-directory=$(TMPDIR) $(TEX_ATS_EN)
	mv $(TMPDIR)/ats_en.pdf $(PDF_ATS_EN)

$(PDF_ATS_ES): $(TEX_ATS_ES)
	mkdir -p $(PDFDIR) $(TMPDIR)
	pdflatex -output-directory=$(TMPDIR) $(TEX_ATS_ES)
	pdflatex -output-directory=$(TMPDIR) $(TEX_ATS_ES)
	mv $(TMPDIR)/ats_es.pdf $(PDF_ATS_ES)

clean:
	rm -rf $(TMPDIR)/ $(PDFDIR)/

watch:
	while inotifywait -e modify $(TEX_EN) $(TEX_ES) $(TEX_ATS_EN) $(TEX_ATS_ES) $(CLS); do make all; done

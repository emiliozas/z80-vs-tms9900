# PDF surinkimas: `make`; tarpinių failų išvalymas: `make clean`;
# pateikimo archyvas su visa Git istorija: `make archive`.

TEX_DIR = tekstas
PDF     = Z80_vs_TMS9900.pdf
ARCHIVE = Z80_vs_TMS9900.tgz

all: $(PDF)

$(PDF): $(TEX_DIR)/main.tex $(TEX_DIR)/literatura.tex $(wildcard $(TEX_DIR)/skyriai/*.tex)
	cd $(TEX_DIR) && latexmk -xelatex -interaction=nonstopmode -halt-on-error main.tex
	cp $(TEX_DIR)/main.pdf $(PDF)

clean:
	cd $(TEX_DIR) && latexmk -C main.tex

archive: $(PDF)
	tar -czf ../$(ARCHIVE) --exclude='$(TEX_DIR)/main.pdf' -C .. $(notdir $(CURDIR))

.PHONY: all clean archive

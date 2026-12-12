# Z80 ir TMS9900 architektūrų palyginimas

Kompiuterių architektūros užduotis: dviejų 1976 m. išleistų procesorių,
Zilog Z80 ir Texas Instruments TMS9900, palyginimas.

## Katalogų struktūra

| Kelias | Turinys |
|---|---|
| `tekstas/main.tex` | Pagrindinis LaTeX failas |
| `tekstas/skyriai/` | Skyriai; failo numeris atitinka užduoties klausimo numerį (pvz. `05-registrai.tex` – 5 klausimas) |
| `tekstas/literatura.tex` | Šaltinių sąrašas Harvardo (Cite Them Right) stiliumi |
| `saltiniai/` | Naudotų šaltinių (žinynų) kopijos |
| `Z80_vs_TMS9900.pdf` | Surinktas galutinis tekstas |

Specialūs kodai (MD5, UUID) failų varduose nenaudojami.

## Surinkimas

Reikia XeLaTeX (TeX Live) su `polyglossia`, `natbib` ir `latexmk`.

```sh
make            # surenka Z80_vs_TMS9900.pdf
make clean      # pašalina tarpinius failus
make archive    # sukuria ../Z80_vs_TMS9900.tgz su visa Git istorija
```

Be `make`:

```sh
cd tekstas
xelatex main.tex
xelatex main.tex   # antrą kartą – turiniui ir nuorodoms
```

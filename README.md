# cv-aldilas

Curriculum vitae of Aldilas Achmad Nursetyo, MD, MS — written in R Markdown and
typeset with the [vitae](https://pkg.mitchelloharawild.com/vitae/) package
(`awesomecv` template).

**Latest PDF:** [`output/CV-Aldilas.pdf`](output/CV-Aldilas.pdf)

## Files

| File | Purpose |
| --- | --- |
| `cv.Rmd` | The CV. Contact details in the YAML header; education and employment in the `data` chunk. |
| `publications.bib` | Publication list, exported from Zotero. |
| `render.R` | Builds `output/CV-Aldilas.pdf`. |

Nothing else in this repository is a source file. `awesome-cv.cls` and `fonts/`
appear during a render because vitae copies them in; they are gitignored and
regenerated every time.

## Building

Requires R with `rmarkdown`, `vitae`, and `tidyverse`, plus a XeLaTeX
installation (TinyTeX is what this project uses).

```r
install.packages(c("rmarkdown", "vitae", "tidyverse"))
tinytex::install_tinytex()   # only if you have no LaTeX yet
```

Then, from the repository root:

```sh
Rscript render.R
```

Or in RStudio, open `cv-aldilas.Rproj` and knit `cv.Rmd` — note that knitting
writes the PDF next to `cv.Rmd` rather than into `output/`, so use `render.R`
when updating the committed copy.

## Editing

- **Contact details, job title, social handles** — YAML header of `cv.Rmd`.
- **Education, employment** — the `tribble()` calls in the `data` chunk. Each
  employment row's `details` is a `list()` of bullet points.
- **Publications** — add BibTeX entries to `publications.bib` (re-export from
  Zotero rather than hand-editing where possible). Entries are printed newest
  first; no `.bib` edits are needed in `cv.Rmd`.

Re-run `Rscript render.R` and commit both the changed source and the rebuilt
`output/CV-Aldilas.pdf`.

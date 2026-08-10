# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repo is

A single-CV repository (Aldilas Achmad Nursetyo). There is no application code: `cv.Rmd` is an R Markdown document that knits, via the `vitae` package's `awesomecv` template and XeLaTeX, to `output/CV-Aldilas.pdf`. The committed PDF is the deliverable.

Only three files are sources — `cv.Rmd`, `publications.bib`, `render.R`. Everything else in the working tree after a build is generated.

## Build

```sh
Rscript render.R          # -> output/CV-Aldilas.pdf
```

`render.R` sets its own working directory from `--file=`, so it can be invoked from anywhere. Rendering `cv.Rmd` directly must happen with the working directory set to the repo root, or `publications.bib` will not resolve.

Requires `rmarkdown`, `vitae` (0.6.0), `tidyverse`, and XeLaTeX (TinyTeX at `~/Library/TinyTeX`). There is no `renv` or lockfile — packages come from the user's global R library.

## Generated files — do not edit or commit

During a render, `vitae` copies `awesome-cv.cls` and `fonts/` (Roboto + FontAwesome) into the directory next to `cv.Rmd`. **These are not sources.** They reappear on every render and are gitignored, along with `*.tex`, `*.aux`, `*.log`, `*.out`, `*.knit.md`, and `*_files/`.

This matters because the repo previously tracked ~5MB of those copies across four directories and they were mistaken for shared assets. If a `.cls`, `.sty`, or font file shows up in `git status`, the fix is a `.gitignore` rule, never a commit. The one intentional exception is `output/CV-Aldilas.pdf`, which is tracked.

## Editing the CV

- **Contact details, job title, social handles, output format** — YAML header of `cv.Rmd`.
- **Education, employment, projects, organizations** — `tribble()` calls in the `data` chunk near the top. Column order in the tribble does not have to match the argument order in the entry functions; entries are emitted by explicit column name.
- **`detailed_entries()` argument order is not what it looks like.** The signature is `detailed_entries(data, what, when, with, where, why)`, but in the `awesomecv` template the **3rd argument (`with`) renders as the bold headline** and the 1st (`what`) as the small-caps subtitle; 4th is top-right, 2nd is the date below it. So the headline-first reading is wrong — putting the project title in the `what` slot silently demotes it and promotes the funder. Both existing calls follow the same shape, with the bold field third:
  - `detailed_entries(employment, role, dates, company, loc, details)` → bold company
  - `detailed_entries(projects, role, dates, project, funder, details)` → bold project title
- **Bullets** — the `details` column is a list-column; each row's value is a `list()` of strings, one per bullet. A row with a single bullet still needs `list("...")`.
- **Organization** uses `brief_entries(organizations, organization, dates)`. Its optional third argument renders in a narrow right-hand column that wraps long text badly, so institution names are folded into the `organization` string instead.
- A manual `\newpage` sits before `# Organization` to stop the heading being orphaned at the foot of the Projects page. If sections are added or removed, re-check whether it still helps.
- **Publications** — append BibTeX to `publications.bib` (a Zotero export; `file =` fields point at a local Zotero store and are harmless). `bibliography_entries()` picks entries up automatically, sorted by `arrange(desc(issued))`; no change to `cv.Rmd` is needed.

After any content change, re-run `Rscript render.R` and commit the source change together with the rebuilt `output/CV-Aldilas.pdf`, so the tracked PDF never lags the source.

## History

Before the August 2026 cleanup the repo held three CVs: a legacy Pandoc-template CV at the root (`CV_aldilas.Rmd` + `svm-latex-cv.tex`), a `vitae` CV including ASEAN Biological Threats Surveillance Centre employment, and this one (the "no ABVC" variant, kept as canonical). The upstream `vitae::moderncv` "Marie Curie" demo was also present. All were removed; recover any of them from git history rather than assuming the content was lost.

#!/usr/bin/env Rscript

# Renders cv.Rmd to output/CV-Aldilas.pdf.
#
#   Rscript render.R
#
# vitae drops awesome-cv.cls and fonts/ next to cv.Rmd while rendering. Both are
# regenerated on every run and are gitignored -- do not edit or commit them.

args <- commandArgs(trailingOnly = FALSE)
file_arg <- grep("^--file=", args, value = TRUE)
if (length(file_arg) > 0) {
  setwd(dirname(normalizePath(sub("^--file=", "", file_arg[1]))))
}

rmarkdown::render(
  "cv.Rmd",
  output_file = "CV-Aldilas.pdf",
  output_dir = "output"
)

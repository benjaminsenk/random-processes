# Redraws the figure of every chapter:  Rscript make_figures.R
for (f in list.files(pattern = "^run\\.R$", recursive = TRUE)) {
  message(f)
  source(f, local = new.env(parent = globalenv()))
}

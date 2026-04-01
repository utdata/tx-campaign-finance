library(quarto)
library(tidyverse)
library(fs)

# List of district inputs
district_inputs <- 1:3 |> as.character()


# Create tibble for rendering reports
district_reports <- tibble(
  input = "pr-district-template.qmd", 
  output_file = str_glue("hd-{district_inputs}.html"),
  execute_params = map(district_inputs, ~list(district = .x))  # Map each district as a parameter
)

# Render reports for each district
pwalk(district_reports, quarto_render)

hd_files <- dir_ls(path = ".", glob = "hd-*")

file_move(hd_files, "_site/")
file_move("pr-district-template_files", "_site/")


library(quarto)
library(tidyverse)

# List of district inputs
district_inputs <- c("1", "2", "3")

# Create tibble for rendering reports
district_reports <- tibble(
  input = "report_template.qmd",
  output_file = str_glue("{district_inputs}.html"),
  output_dir = "docs",
  execute_params = map(district_inputs, ~list(district = .x))  # Map each district as a parameter
)

# Render reports for each district
pwalk(district_reports, quarto_render)
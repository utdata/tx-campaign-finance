library(quarto)
library(tidyverse)
library(fs)
library(beepr)

# List of district inputs
district_inputs <- 1:150 |> as.character()


# Create tibble for rendering reports
district_reports <- tibble(
  input = "pr-district-template.qmd", 
  output_file = str_glue("hd-{district_inputs}.html"),
  execute_params = map(district_inputs, ~list(district = .x))  # Map each district as a parameter
)

# Render reports for each district
pwalk(district_reports, quarto_render)

# creates a list of all the rendered hd- files
hd_files <- dir_ls(path = ".", glob = "hd-*")

# moves all those files into _site
file_move(hd_files, "_site/")

# When hd- files are rendered, it creates a _files directory with html assets,
# which we need to move into _site. However, file_move() won't work if
# the folder is already there from a previous render, so we remove any old one
# before moving in the new one.
if (dir_exists("_site/pr-district-template_files")) {file_delete("_site/pr-district-template_files")}
file_move("pr-district-template_files", "_site/")

#KH:: Okay, as far as I know this worked just fine, but I got this error message: Length of `path` must equal length of `new_path`

# sound to note completion
beepr::beep(4)

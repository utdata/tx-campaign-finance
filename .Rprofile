# activates the virtual environment if it exists
if (file.exists("./.venv")) {
  reticulate::use_virtualenv("./.venv", required = TRUE)
  message(".venv activated successfully.")
} else {
  message("No .venv found. Run venv-setup.R or render the Quarto project to set it up.")
}

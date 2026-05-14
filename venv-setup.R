# This script sets up a Python virtual environment in this project 
# so that plotly images can be saved programmatically as PNGs

if (!reticulate::virtualenv_exists("./.venv")) {
  reticulate::virtualenv_create("./.venv")
  reticulate::virtualenv_install("./.venv", packages = c("kaleido", "plotly"))
  reticulate::py_run_string("import kaleido; kaleido.get_chrome_sync()")
}

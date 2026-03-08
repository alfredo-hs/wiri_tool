# Cloud Run Deployment Notes

## App structure detected

This repository is a root-level Shiny app using `ui.R` + `server.R` (no `app.R`), with static assets in `www/` and bundled example data in `data/`.

## Files added

- `Dockerfile`
- `.dockerignore`
- `DEPLOYMENT.md`

No app logic files were changed.

## Dockerfile strategy

- Base image: `rocker/shiny:latest`
- Installs required R packages explicitly (no `renv.lock` found):
  - `shiny`, `shinythemes`, `plotly`, `dplyr`, `tidyr`, `ggplot2`, `readr`, `stringi`, `tibble`, `markdown`
- Copies the repository into `/app`
- Runs the app with:
  - host bound to `0.0.0.0`
  - port from `Sys.getenv("PORT", "8080")`

Entrypoint command:

```bash
R -e "shiny::runApp('/app', host='0.0.0.0', port=as.numeric(Sys.getenv('PORT', '8080')))"
```

## Cloud Run expectations

- Cloud Run injects `PORT` at runtime; the container must listen on that port.
- The service is deployed from GitHub using Dockerfile build mode, so no `cloudbuild.yaml` is required for the basic path.
- The app process must be the foreground process in the container (handled by `CMD`).

## Assumptions and dependency notes

- No `renv` lockfile exists in this repo, so package install is inferred from code usage.
- No extra Linux system libraries are explicitly installed; this assumes CRAN package build/install works with the Rocker base image defaults.

FROM rocker/shiny:latest

WORKDIR /app

# Install only the R packages required by this app (no renv.lock in repo).
RUN R -e "install.packages(c('shiny','shinythemes','plotly','dplyr','tidyr','ggplot2','readr','stringi','tibble','markdown'), repos='https://cloud.r-project.org')"

COPY . /app

RUN chown -R shiny:shiny /app
USER shiny

EXPOSE 8080

CMD ["R", "-e", "shiny::runApp('/app', host='0.0.0.0', port=as.numeric(Sys.getenv('PORT', '8080')))"]

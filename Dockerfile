FROM rocker/shiny:latest

WORKDIR /app

RUN apt-get update && apt-get install -y --no-install-recommends \
    libcurl4-openssl-dev \
    libssl-dev \
    libxml2-dev \
    pkg-config \
    && rm -rf /var/lib/apt/lists/*

RUN R -e "install.packages(c('shiny','shinythemes','plotly','dplyr','tidyr','ggplot2','readr','stringi','tibble','markdown'), repos='https://cloud.r-project.org')"

COPY . /app

RUN chown -R shiny:shiny /app
USER shiny

EXPOSE 8080

CMD ["R", "-e", "shiny::runApp('/app', host='0.0.0.0', port=as.numeric(Sys.getenv('PORT', '8080')))"]

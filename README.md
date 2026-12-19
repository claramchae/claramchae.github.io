# Clara Chae - Personal Website

A website showing the work I produced throughout DS 002R: Founations of Data Science, in R. Projects include: text analysis, hypothesis testing, and data visualization in R, SQL queries, a Shiny app, and a data ethics analysis. This was built using Quarto and R and is hosted on GitHub Pages.

**Live site:** https://claramchae.github.io/

## About

I'm a senior (class of '27) at Pomona College studying Environmental Analysis and Economics. This site was built for DS 002R: Foundations of Data Science in R, Fall 2026, with Prof. Jo Hardin.

## Projects
### R Projects

| Project | Description |
|---|---|
| [Country Music Lyrics](https://claramchae.github.io/country.html) | Uses regex to count how often each U.S. state is named in Country Top 30 lyrics (2013–2019) and compares regions. |
| [Amazon Annual Reports](https://claramchae.github.io/amazon.html) | Counts sustainability buzzwords in Amazon's annual reports (2005–2023) to test whether they increased after the 2019 Climate Pledge and first sustainability report. |
| [The Office Lines](https://claramchae.github.io/office.html) | Looks at lines scripted to be performed in accents in *The Office* by character and accent type. |
| [Climate Change](https://claramchae.github.io/climatechange.html) | Uses permutations to test a null hypothesis comparing mean global surface temperature in 1996–2025 to the 1951–1980 baseline. |

### Data Ethics

| Project | Description |
|---|---|
| [Social Media Platforms](https://claramchae.github.io/ethics.html) | Evaluates Instagram's data practices against the four principles of the Manifesto for Data Practices. |

### SQL Projects

| Project | Description |
|---|---|
| [Stanford Open Policing Project](https://claramchae.github.io/openpolicing.html) | Uses SQL queries to analyze a data from Stanford's Open Policing Project. Looks at trends in Houston stops (including during COVID-19), Massachusetts search and hit rates by race, and San Francisco citation rates by race and sex. |

### Shiny Apps

| Project | Description |
|---|---|
| [Voluntary Carbon Offsets Search Tool](https://claramchae.github.io/offsets.html) | A Shiny app for searching through 300,000+ voluntary carbon offset purchases. |

## Tools

- **Languages:** R, SQL
- **R packages:** tidyverse (readr, dplyr, tidyr, stringr, purrr, forcats, ggplot2), knitr, shiny
- **Site:** Quarto, published with GitHub Pages

## Repository structure

- `_quarto.yml`: site configuration and navbar
- `index.qmd`: About page
- `*.qmd`: one file per project (code and write-up)
- `docs/`: rendered HTML served by GitHub Pages

## Reproducing the site

Install R, Quarto, and the packages listed above. Then run this from the project root:

```r
quarto::quarto_render()
```

## Data sources

- **Country Music Lyrics:** Smith, G. (2020). Country Top 30 lyrics dataset. Accessed via TidyTuesday, curated by N. Sosibo.
- **Amazon Annual Reports:** Amazon Investor Relations, annual reports 2005–2023. Accessed via TidyTuesday (March 25, 2025), curated by G. Vander Vinne.
- **The Office:** Rhea, L. *The Office Scripts Dataset*. Kaggle / data.world Open Data Community.
- **Climate Change:** ClimateChangeTracker.org yearly global surface temperature, based on Forster et al., "Indicators of Global Climate Change 2025," *Earth System Science Data* (2026). The data averages HadCRUT5, NOAAGlobalTemp, Berkeley Earth, and Kadow et al.
- **Open Policing:** Pierson, E., et al. (2020). "A large-scale analysis of racial disparities in police stops across the United States." *Nature Human Behaviour*. Stanford Open Policing Project.
- **Carbon Offsets:** Berkeley Carbon Trading Project. *Voluntary Registry Offsets Database (VROD)*. UC Berkeley Goldman School of Public Policy. Data through June 30, 2026.

## References

- McCann, et al. (2026). Systematic scoping review on the ethics of social media companies and the attention economy.
- *Manifesto for Data Practices*. https://datapractices.org/manifesto/
- Meta. (2026). Instagram Privacy Policy.

## Author

Clara Chae · [GitHub](https://github.com/claramchae) · [LinkedIn](https://www.linkedin.com/in/clara-chae-041946226/)

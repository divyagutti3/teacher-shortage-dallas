
# Understanding Teacher Staffing Shortages in Dallas County, Texas
### Integrating Administrative, Demographic, and Social Media Data

## Project Information

- **Authors:** Tynshana Boone, Aida Camacho Ponce De Leon, Divya Gutti, and Victoria Tatum
- **Institution:** The University of Texas at Dallas
- **Course:** EPPS 6302: Methods of Data Collection and Production
- **Instructor:** Dr. Karl Ho
- **Semester:** Fall 2026
- **Project Status:** Final report submitted; repository consolidation in progress.

## Project Overview

This project examines teacher staffing conditions across 16 independent school districts (ISDs) serving portions of Dallas County, Texas. It integrates administrative records, demographic and socioeconomic estimates, and publicly accessible social media discussions to develop a reproducible framework for examining teacher staffing challenges.

Rather than establishing a definitive count of teacher vacancies, the study evaluates how complementary data sources can characterize workforce conditions, staffing pressure, and public discussions of staffing-related issues.

## Research Question

How can administrative, demographic, and social media data be combined to characterize teacher staffing conditions and public discussions of staffing challenges across independent school districts serving Dallas County, Texas?

## Study Area

The study includes 16 selected ISDs:

- Carrollton-Farmers Branch
- Cedar Hill
- Coppell
- Dallas
- DeSoto
- Duncanville
- Ferris
- Garland
- Grand Prairie
- Grapevine-Colleyville
- Highland Park
- Irving
- Lancaster
- Mesquite
- Richardson
- Sunnyvale

Districts are analyzed in their entirety, including portions extending beyond Dallas County boundaries.

## Data Sources

| Source | Coverage | Purpose |
|---|---|---|
| Texas Education Agency (TEA) | 2019–2020 to 2024–2025 | Teacher workforce and staffing indicators |
| U.S. Census Bureau (ACS) | 2019–2024 five-year estimates | Demographic and socioeconomic context |
| TIGER/Line Geographic Files | 2025 | School district boundaries and spatial analysis |
| Facebook | Historical and extended periods through 2026 | Staffing-related discussions |
| YouTube | August 2019–May 2024 | Statewide discussions and engagement trends |

## Methodology

### TEA Administrative Data

- Collection of 96 Texas Academic Performance Reports (TAPR).
- Automated PDF extraction using R.
- Initial extraction of 109 variables across 96 district-year observations.
- Data cleaning, standardization, missing-value assessment, and validation.
- Construction of workforce, compensation, retention, and instructional staffing indicators.

### Census and Geographic Integration

- Programmatic data collection through the Census API.
- Geographic crosswalk between TEA district identifiers and Census GEOIDs.
- Integration of administrative and demographic records into a balanced panel of 96 district-year observations.
- Construction of derived socioeconomic and demographic indicators.
- Spatial, cross-sectional, and longitudinal analysis.
- Pearson and Spearman correlations and sensitivity analyses.

### Facebook Data

- Automated post and comment collection using the Apify API.
- District-specific and regional search strategies.
- Geographic attribution, temporal classification, and duplicate removal.
- Final analytical corpus of 914 comments.
- Word-frequency analysis, keyword-in-context analysis, keyness, and Latent Dirichlet Allocation (LDA) topic modeling.

### YouTube Data

- Video and comment collection using the YouTube Data API v3.
- Relevance screening and text preprocessing.
- Analysis of engagement and interest over time.
- Word-frequency, co-occurrence, keyness, and sentiment analysis.
- Comparative analysis of high-engagement videos.

## Selected Findings

- Teacher turnover and student–teacher ratios capture distinct dimensions of staffing conditions.
- DeSoto ISD reported the highest turnover rate and student–teacher ratio among the selected districts in 2024–2025.
- Median household income was positively associated with average teacher experience (Pearson r = 0.79).
- Unemployment was positively associated with teacher turnover (r = 0.55) and students per teacher (r = 0.63).
- Facebook discussions frequently addressed student support, compensation, and recruitment.
- YouTube engagement was disproportionately influenced by a small number of high-engagement videos.

These findings are descriptive and exploratory rather than causal or definitive measures of teacher shortages.

## Repository Contents

The repository is being organized to include:

- Raw and processed datasets
- Data collection and extraction scripts
- Geographic crosswalks
- Data dictionaries
- Data cleaning and validation procedures
- Statistical and computational text analysis scripts
- Maps, figures, and supplementary tables
- Research documentation and final report

## Scalability and Future Research

The reproducible framework developed in this study could be extended to additional school districts across Texas and updated as new administrative and demographic records become available.

Future research could incorporate prospective collection of teacher job postings from district recruitment websites, where website access policies permit. Periodic collection throughout an academic year could support the construction of a longitudinal recruitment dataset, enabling examination of posting frequency, duration, instructional specialties, and repeated advertisements.

Additional vacancy records, substitute teacher staffing information, and recruitment outcomes could further strengthen the measurement of teacher staffing demand.

## Limitations

- Administrative indicators do not directly measure teacher vacancies.
- Census estimates are subject to sampling uncertainty and overlapping reporting periods.
- Social media data are nonprobability samples and are not representative of public opinion.
- Geographic and temporal coverage differs across data sources.
- Observed statistical associations do not establish causal relationships.

## Data and Code Availability

This repository serves as a centralized location for research scripts, datasets, methodological documentation, and supplementary analytical outputs.

Repository consolidation and documentation are currently in progress. The availability of individual datasets and scripts may vary while materials are being organized.

## AI Use Disclosure

Generative AI tools, including Claude (Anthropic) and ChatGPT (OpenAI), were used throughout various stages of this research project. Their use included assistance with:

- Developing, debugging, and refining R code for data collection, processing, analysis, and visualization.
- Exploring alternative data sources, collection strategies, and analytical approaches.
- Troubleshooting API requests, regular expressions, geographic identifiers, and data integration procedures.
- Reviewing statistical outputs and identifying methodological limitations.
- Developing research documentation, data dictionaries, and repository organization.
- Drafting, editing, summarizing, and refining written content and presentation materials.
- Reviewing grammar, clarity, citations, and APSA formatting.

AI-assisted outputs were subject to author review, revision, and verification. The authors retained responsibility for research design, methodological decisions, interpretation of findings, and final written content.

## Data Sources and Resources

- [Texas Academic Performance Reports (TAPR)](https://rptsvr1.tea.texas.gov/perfreport/tapr/)
- [American Community Survey (ACS) API](https://www.census.gov/programs-surveys/acs/data/data-via-api.html)
- [2025 TIGER/Line Shapefiles](https://www.census.gov/geographies/mapping-files/time-series/geo/tiger-line-file.2025.html)
- [Apify Facebook Search Scraper](https://apify.com/apify/facebook-search-scraper)
- [Apify Facebook Comments Scraper](https://apify.com/apify/facebook-comments-scraper)
- [YouTube Data API v3](https://developers.google.com/youtube/v3/docs)

## Disclaimer

This project was conducted for academic research purposes as part of EPPS 6302 at the University of Texas at Dallas. The findings do not represent the official positions of the university, participating school districts, or data providers.

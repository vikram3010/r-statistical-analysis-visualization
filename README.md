# R Statistical Analysis and Visualization

This repository contains a complete statistical analysis and visualization workflow built in **R**. The project demonstrates practical data cleaning, exploratory data analysis, KPI creation, hypothesis testing, regression modeling, and communication of insights through visual reports.

## Project Objective

The goal is to analyze campaign performance across marketing channels and customer segments. The workflow answers questions such as:

- Which channels generate the strongest revenue and conversion outcomes?
- How do spend, clicks, and conversions relate to revenue?
- Are average conversion rates significantly different across channels?
- Which variables best explain revenue performance?
- How can cleaned data and statistical outputs be converted into clear visual insights?

## Repository Structure

```text
r-statistical-analysis-visualization/
├── data/
│   └── marketing_campaign_metrics.csv
├── scripts/
│   ├── 01_data_cleaning_analysis.R
│   └── 02_visualizations.R
├── outputs/
│   ├── channel_kpi_summary.csv
│   └── figures/
│       ├── revenue_by_channel.png
│       ├── spend_vs_revenue.png
│       └── weekly_revenue_trend.png
├── report/
│   └── analysis_summary.md
├── requirements.R
└── README.md
```

## Tools and Methods

- **Language:** R
- **Libraries:** tidyverse, ggplot2, dplyr, readr, lubridate, broom, scales
- **Techniques:** data cleaning, missing-value handling, duplicate removal, KPI engineering, EDA, visualization, t-test, ANOVA, correlation analysis, linear regression
- **Outputs:** cleaned summaries, statistical test results, regression summary, and publication-style charts

## Key Workflow

1. Load and inspect campaign performance data.
2. Clean missing values and remove duplicate records.
3. Engineer metrics such as CTR, conversion rate, cost per conversion, and ROI.
4. Summarize KPIs by channel, region, and customer segment.
5. Run statistical tests to compare group-level performance.
6. Build visualizations for revenue, conversion behavior, and spend efficiency.
7. Export results for reporting.

## Example Outputs

The repository includes generated visual outputs in `outputs/figures/`:

- Revenue by channel
- Weekly revenue trend
- Ad spend vs revenue

## How to Run

Install the required R packages:

```r
source("requirements.R")
```

Run the analysis scripts in order:

```r
source("scripts/01_data_cleaning_analysis.R")
source("scripts/02_visualizations.R")
```

Outputs will be written to:

```text
outputs/
outputs/figures/
```

## Project Highlights

- Built a reproducible R analysis pipeline from raw data to reporting outputs.
- Applied statistical testing to compare performance across marketing channels.
- Created clear KPI tables for revenue, conversion rate, ROI, and satisfaction.
- Designed visualizations that communicate business and analytical findings clearly.
- Demonstrated practical analytics skills relevant to data analyst, data scientist, and business intelligence roles.

## Author

Sai Vikram Karna Ananth Balasingam  
MS Data Science, University of Maryland, College Park  
GitHub: [vikram3010](https://github.com/vikram3010)

# R Statistical Analysis and Visualization
# Script 01: Data Cleaning, KPI Engineering, and Statistical Analysis

source("requirements.R")

raw_path <- "data/marketing_campaign_metrics.csv"
output_dir <- "outputs"
fig_dir <- "outputs/figures"

dir.create(output_dir, showWarnings = FALSE, recursive = TRUE)
dir.create(fig_dir, showWarnings = FALSE, recursive = TRUE)

campaign_raw <- read_csv(raw_path, show_col_types = FALSE)

cat("Raw rows:", nrow(campaign_raw), "\n")
cat("Raw columns:", ncol(campaign_raw), "\n")
cat("Missing values before cleaning:\n")
print(colSums(is.na(campaign_raw)))

campaign_clean <- campaign_raw %>%
  distinct() %>%
  mutate(
    date = as.Date(date),
    channel = as.factor(channel),
    region = as.factor(region),
    customer_segment = as.factor(customer_segment)
  ) %>%
  group_by(channel) %>%
  mutate(
    ad_spend = if_else(is.na(ad_spend), median(ad_spend, na.rm = TRUE), ad_spend),
    revenue = if_else(is.na(revenue), median(revenue, na.rm = TRUE), revenue),
    satisfaction_score = if_else(
      is.na(satisfaction_score),
      median(satisfaction_score, na.rm = TRUE),
      satisfaction_score
    )
  ) %>%
  ungroup() %>%
  mutate(
    ctr = clicks / impressions,
    conversion_rate = conversions / if_else(clicks == 0, NA_real_, clicks),
    cost_per_click = ad_spend / if_else(clicks == 0, NA_real_, clicks),
    cost_per_conversion = ad_spend / if_else(conversions == 0, NA_real_, conversions),
    roi = (revenue - ad_spend) / ad_spend
  )

cat("Clean rows:", nrow(campaign_clean), "\n")
cat("Missing values after cleaning:\n")
print(colSums(is.na(campaign_clean)))

channel_summary <- campaign_clean %>%
  group_by(channel) %>%
  summarise(
    total_spend = sum(ad_spend),
    total_revenue = sum(revenue),
    total_impressions = sum(impressions),
    total_clicks = sum(clicks),
    total_conversions = sum(conversions),
    avg_ctr = mean(ctr, na.rm = TRUE),
    avg_conversion_rate = mean(conversion_rate, na.rm = TRUE),
    avg_cost_per_conversion = mean(cost_per_conversion, na.rm = TRUE),
    avg_roi = mean(roi, na.rm = TRUE),
    avg_satisfaction = mean(satisfaction_score, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(desc(total_revenue))

segment_summary <- campaign_clean %>%
  group_by(customer_segment) %>%
  summarise(
    total_revenue = sum(revenue),
    total_conversions = sum(conversions),
    avg_order_value = sum(revenue) / sum(conversions),
    avg_satisfaction = mean(satisfaction_score, na.rm = TRUE),
    .groups = "drop"
  ) %>%
  arrange(desc(total_revenue))

write_csv(campaign_clean, file.path(output_dir, "cleaned_campaign_metrics.csv"))
write_csv(channel_summary, file.path(output_dir, "channel_kpi_summary.csv"))
write_csv(segment_summary, file.path(output_dir, "segment_kpi_summary.csv"))

# Statistical tests
anova_conversion <- aov(conversion_rate ~ channel, data = campaign_clean)
anova_revenue <- aov(revenue ~ channel, data = campaign_clean)
revenue_model <- lm(revenue ~ ad_spend + clicks + conversions + satisfaction_score + channel + customer_segment, data = campaign_clean)

capture.output(summary(anova_conversion), file = file.path(output_dir, "anova_conversion_rate_by_channel.txt"))
capture.output(summary(anova_revenue), file = file.path(output_dir, "anova_revenue_by_channel.txt"))
capture.output(summary(revenue_model), file = file.path(output_dir, "revenue_regression_summary.txt"))

model_coefficients <- tidy(revenue_model)
write_csv(model_coefficients, file.path(output_dir, "revenue_regression_coefficients.csv"))

cat("Analysis complete. Outputs saved to outputs/.\n")

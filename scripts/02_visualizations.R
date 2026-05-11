# R Statistical Analysis and Visualization
# Script 02: Visualization Generation

source("requirements.R")

input_path <- "outputs/cleaned_campaign_metrics.csv"
fig_dir <- "outputs/figures"
dir.create(fig_dir, showWarnings = FALSE, recursive = TRUE)

campaign <- read_csv(input_path, show_col_types = FALSE) %>%
  mutate(date = as.Date(date))

revenue_by_channel <- campaign %>%
  group_by(channel) %>%
  summarise(total_revenue = sum(revenue), .groups = "drop") %>%
  arrange(desc(total_revenue))

p1 <- ggplot(revenue_by_channel, aes(x = reorder(channel, total_revenue), y = total_revenue)) +
  geom_col() +
  coord_flip() +
  scale_y_continuous(labels = dollar_format()) +
  labs(
    title = "Revenue by Marketing Channel",
    x = "Channel",
    y = "Total Revenue"
  ) +
  theme_minimal(base_size = 13)

ggsave(file.path(fig_dir, "revenue_by_channel.png"), p1, width = 8, height = 5, dpi = 160)

weekly_revenue <- campaign %>%
  mutate(week = floor_date(date, unit = "week")) %>%
  group_by(week) %>%
  summarise(total_revenue = sum(revenue), .groups = "drop")

p2 <- ggplot(weekly_revenue, aes(x = week, y = total_revenue)) +
  geom_line(linewidth = 1) +
  geom_point(size = 2) +
  scale_y_continuous(labels = dollar_format()) +
  labs(
    title = "Weekly Revenue Trend",
    x = "Week",
    y = "Total Revenue"
  ) +
  theme_minimal(base_size = 13)

ggsave(file.path(fig_dir, "weekly_revenue_trend.png"), p2, width = 8, height = 5, dpi = 160)

p3 <- ggplot(campaign, aes(x = ad_spend, y = revenue, color = channel)) +
  geom_point(alpha = 0.65) +
  geom_smooth(method = "lm", se = FALSE) +
  scale_x_continuous(labels = dollar_format()) +
  scale_y_continuous(labels = dollar_format()) +
  labs(
    title = "Ad Spend vs Revenue",
    x = "Ad Spend",
    y = "Revenue",
    color = "Channel"
  ) +
  theme_minimal(base_size = 13)

ggsave(file.path(fig_dir, "spend_vs_revenue.png"), p3, width = 8, height = 5, dpi = 160)

p4 <- ggplot(campaign, aes(x = channel, y = conversion_rate)) +
  geom_boxplot() +
  scale_y_continuous(labels = percent_format()) +
  labs(
    title = "Conversion Rate Distribution by Channel",
    x = "Channel",
    y = "Conversion Rate"
  ) +
  theme_minimal(base_size = 13)

ggsave(file.path(fig_dir, "conversion_rate_boxplot.png"), p4, width = 8, height = 5, dpi = 160)

cat("Visualizations saved to outputs/figures/.\n")

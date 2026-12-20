options(stringsAsFactors = FALSE)
required <- c("readr", "dplyr", "ggplot2", "tidyr")
missing <- required[!vapply(required, requireNamespace, logical(1), quietly = TRUE)]
if (length(missing)) {
  stop("Missing R packages: ", paste(missing, collapse = ", "),
       ". Install with install.packages(c(", paste(sprintf('"%s"', missing), collapse=", "), ")).")
}
library(readr)
library(dplyr)
library(ggplot2)
library(tidyr)

args <- commandArgs(trailingOnly = TRUE)
input_file <- args[1]
out_dir <- args[2]
dir.create(out_dir, recursive = TRUE, showWarnings = FALSE)

dat <- read_csv(input_file, show_col_types = FALSE)
needed <- c("group", "anti_score", "pro_score")
if (!all(needed %in% names(dat))) {
  stop("Input CSV must contain columns: ", paste(needed, collapse=", "),
       ". Found: ", paste(names(dat), collapse=", "))
}
dat <- dat %>%
  mutate(
    group = factor(group, levels = c("Control", "HT")),
    anti_score = as.numeric(anti_score),
    pro_score = as.numeric(pro_score)
  ) %>%
  filter(!is.na(group), is.finite(anti_score), is.finite(pro_score))

if (nrow(dat) != 66 || sum(dat$group == "HT") != 16 || sum(dat$group == "Control") != 50) {
  warning("Sample counts differ from the expected 66 (16 HT, 50 Control). Report will use rows present in the input file.")
}
if (any(table(dat$group) < 2)) stop("Each group needs at least two valid observations.")

wilcox_anti <- wilcox.test(anti_score ~ group, data = dat, exact = FALSE)
wilcox_pro <- wilcox.test(pro_score ~ group, data = dat, exact = FALSE)
p_raw <- c(anti_score = wilcox_anti$p.value, pro_score = wilcox_pro$p.value)
p_adj <- p.adjust(p_raw, method = "BH")
cor_test <- cor.test(dat$anti_score, dat$pro_score, method = "spearman", exact = FALSE)

summ <- dat %>%
  group_by(group) %>%
  summarise(
    n = n(),
    anti_median = median(anti_score),
    anti_Q1 = unname(quantile(anti_score, 0.25)),
    anti_Q3 = unname(quantile(anti_score, 0.75)),
    pro_median = median(pro_score),
    pro_Q1 = unname(quantile(pro_score, 0.25)),
    pro_Q3 = unname(quantile(pro_score, 0.75)),
    .groups = "drop"
  )
write_csv(summ, file.path(out_dir, "group_summary.csv"))

stats <- tibble(
  outcome = c("anti_score", "pro_score"),
  wilcoxon_p = unname(p_raw),
  BH_adjusted_p = unname(p_adj)
)
write_csv(stats, file.path(out_dir, "statistical_tests.csv"))

fmt_p <- function(x) ifelse(x < 0.001, format(x, scientific = TRUE, digits = 3), sprintf("%.4f", x))
fmt_num <- function(x) sprintf("%.2f", x)
summary_html <- paste(capture.output(print(as.data.frame(summ), row.names = FALSE)), collapse = "\n")
stats_html <- paste(capture.output(print(as.data.frame(stats), row.names = FALSE)), collapse = "\n")

# Figure 1: anti-score by group
p1 <- ggplot(dat, aes(group, anti_score, fill = group)) +
  geom_boxplot(width = 0.55, alpha = 0.55, outlier.shape = NA) +
  geom_jitter(width = 0.12, alpha = 0.7, size = 2) +
  labs(title = "Anti-score by study group", x = NULL, y = "anti_score") +
  theme_minimal(base_size = 13) + theme(legend.position = "none")
ggsave(file.path(out_dir, "01_anti_score_by_group.png"), p1, width = 7, height = 5, dpi = 300)

# Figure 2: pro-score by group
p2 <- ggplot(dat, aes(group, pro_score, fill = group)) +
  geom_boxplot(width = 0.55, alpha = 0.55, outlier.shape = NA) +
  geom_jitter(width = 0.12, alpha = 0.7, size = 2) +
  labs(title = "Pro-score by study group", x = NULL, y = "pro_score") +
  theme_minimal(base_size = 13) + theme(legend.position = "none")
ggsave(file.path(out_dir, "02_pro_score_by_group.png"), p2, width = 7, height = 5, dpi = 300)

# Figure 3: relationship between scores
p3 <- ggplot(dat, aes(anti_score, pro_score, colour = group)) +
  geom_point(size = 2.5, alpha = 0.8) +
  geom_smooth(method = "lm", se = TRUE, colour = "grey35", linewidth = 0.8) +
  labs(title = "Relationship between anti-score and pro-score",
       subtitle = paste0("Spearman rho = ", sprintf("%.3f", unname(cor_test$estimate)),
                         "; p = ", fmt_p(cor_test$p.value)),
       x = "anti_score", y = "pro_score", colour = "Group") +
  theme_minimal(base_size = 13)
ggsave(file.path(out_dir, "03_score_correlation.png"), p3, width = 7, height = 5, dpi = 300)

# Figure 4: score distributions
long <- dat %>% pivot_longer(c(anti_score, pro_score), names_to = "score", values_to = "value")
p4 <- ggplot(long, aes(value, fill = group)) +
  geom_density(alpha = 0.35) +
  facet_wrap(~score, scales = "free", ncol = 1) +
  labs(title = "Score distributions by group", x = "Score", y = "Density", fill = "Group") +
  theme_minimal(base_size = 13)
ggsave(file.path(out_dir, "04_score_distributions.png"), p4, width = 7, height = 7, dpi = 300)

anti_ht <- summ %>% filter(group == "HT")
anti_ctrl <- summ %>% filter(group == "Control")
pro_ht <- summ %>% filter(group == "HT")
pro_ctrl <- summ %>% filter(group == "Control")
rho <- unname(cor_test$estimate)
cor_p <- cor_test$p.value

interpret_anti <- if (p_adj["anti_score"] < 0.05) "The anti_score group distributions differ significantly after BH correction." else "No statistically significant anti_score group difference was detected after BH correction."
interpret_pro <- if (p_adj["pro_score"] < 0.05) "The pro_score group distributions differ significantly after BH correction." else "No statistically significant pro_score group difference was detected after BH correction."

html <- paste0(
'<!doctype html><html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width, initial-scale=1">',
'<title>Hashimoto PANoptosis - Preliminary Analysis Report</title>',
'<style>body{font-family:Arial,sans-serif;max-width:1050px;margin:35px auto;padding:0 20px;line-height:1.55;color:#222}h1,h2{color:#18324b}table{border-collapse:collapse;width:100%;margin:16px 0}th,td{border:1px solid #ccc;padding:8px;text-align:left}th{background:#edf2f7}.note{background:#f4f6f8;padding:12px 16px;border-left:4px solid #64748b}img{max-width:100%;height:auto;border:1px solid #ddd;margin:8px 0 22px}.small{color:#555;font-size:.92em}code{background:#f1f1f1;padding:2px 4px}</style></head><body>',
'<h1>Preliminary Analysis Report</h1>',
'<p><b>Project:</b> Hashimoto thyroiditis and PANoptosis-related immune scores<br>',
'<b>Dataset:</b> HRA001684 bulk thyroid subset<br><b>Analysis date:</b> ', as.character(Sys.Date()), '</p>',
'<div class="note"><b>Scope:</b> This is a preliminary report based on the supplementary immune-score table. It is not a completed bulk RNA-seq differential-expression analysis. No gene-level count matrix was analyzed in this report.</div>',
'<h2>1. Dataset and groups</h2>',
'<p>Analyzed observations: <b>', nrow(dat), '</b>; Control: <b>', sum(dat$group=="Control"), '</b>; HT: <b>', sum(dat$group=="HT"), '</b>. Scores were read from <code>immune_scores_with_metadata.csv</code>.</p>',
'<h2>2. Descriptive statistics</h2><table><tr><th>Group</th><th>n</th><th>anti median (Q1–Q3)</th><th>pro median (Q1–Q3)</th></tr>',
paste0('<tr><td>', as.character(summ$group), '</td><td>', summ$n, '</td><td>',
       fmt_num(summ$anti_median), ' (', fmt_num(summ$anti_Q1), '–', fmt_num(summ$anti_Q3),
       ')</td><td>', fmt_num(summ$pro_median), ' (', fmt_num(summ$pro_Q1), '–',
       fmt_num(summ$pro_Q3), ')</td></tr>', collapse=""),
'</table>',
'<h2>3. Group comparison</h2>',
'<p>Wilcoxon rank-sum tests were used to compare score distributions between HT and Control. The two p-values were adjusted using the Benjamini–Hochberg procedure.</p>',
'<table><tr><th>Score</th><th>Raw p-value</th><th>BH-adjusted p-value</th><th>Result (FDR &lt; 0.05)</th></tr>',
paste0('<tr><td>', stats$outcome, '</td><td>', fmt_p(stats$wilcoxon_p),
       '</td><td>', fmt_p(stats$BH_adjusted_p), '</td><td>',
       ifelse(stats$BH_adjusted_p < 0.05, 'Significant', 'Not significant'),
       '</td></tr>', collapse=""),
'</table>',
'<p><b>anti_score:</b> ', interpret_anti, ' Median HT = ', fmt_num(anti_ht$anti_median),
'; median Control = ', fmt_num(anti_ctrl$anti_median), '.</p>',
'<p><b>pro_score:</b> ', interpret_pro, ' Median HT = ', fmt_num(pro_ht$pro_median),
'; median Control = ', fmt_num(pro_ctrl$pro_median), '.</p>',
'<h2>4. Association between scores</h2>',
'<p>Spearman correlation: rho = <b>', sprintf("%.3f", rho), '</b>; p-value = <b>', fmt_p(cor_p),
'</b>. This describes association, not causation.</p>',
'<h2>5. Figures</h2>',
'<h3>Figure 1. anti_score by group</h3><img src="01_anti_score_by_group.png">',
'<h3>Figure 2. pro_score by group</h3><img src="02_pro_score_by_group.png">',
'<h3>Figure 3. Correlation between scores</h3><img src="03_score_correlation.png">',
'<h3>Figure 4. Score distributions</h3><img src="04_score_distributions.png">',
'<h2>6. Methods</h2><ul>',
'<li>Group labels: HT and Control, based on the sample metadata supplied with the supplementary scores.</li>',
'<li>Descriptive statistics: median and interquartile range (Q1–Q3).</li>',
'<li>Group comparisons: two-sided Wilcoxon rank-sum tests.</li>',
'<li>Multiple testing correction: Benjamini–Hochberg across the two group-comparison tests.</li>',
'<li>Association: Spearman rank correlation.</li></ul>',
'<h2>7. Limitations and next steps</h2><ul>',
'<li>The score table is not a gene-expression count matrix and cannot be used as input to DESeq2.</li>',
'<li>These scores do not directly measure immune-cell abundance unless their original methodology explicitly validates that interpretation.</li>',
'<li>Score direction and biological meaning should be checked against the source paper before describing them as increased/decreased immune activity.</li>',
'<li>Bulk RNA-seq differential expression, PANoptosis candidate-gene analysis, pathway enrichment and ssGSEA remain pending until an appropriate processed gene-expression matrix is obtained.</li>',
'<li>Results are an independent re-analysis of supplementary scores from a previously published dataset, not a claim of a new discovery.</li></ul>',
'<p class="small">Generated automatically from the project input file. Statistical values are recalculated from the rows in that file.</p>',
'</body></html>'
)
writeLines(html, file.path(out_dir, "Hashimoto_initial_report.html"), useBytes = TRUE)
message("Report and figures saved in: ", normalizePath(out_dir))
options(stringsAsFactors = FALSE, warn = 1)

project_root <- "."

required_packages <- c("ggplot2")
missing <- required_packages[
  !vapply(required_packages, requireNamespace, logical(1), quietly = TRUE)
]

if (length(missing)) {
  stop("Install required package(s): ", paste(missing, collapse = ", "))
}

suppressPackageStartupMessages(library(ggplot2))

outdir <- "results/secondary_analysis"
dir.create(file.path(outdir, "tables"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(outdir, "figures"), recursive = TRUE, showWarnings = FALSE)
dir.create(file.path(outdir, "logs"), recursive = TRUE, showWarnings = FALSE)

log_file <- file.path(outdir, "logs", "secondary_analysis.log")
sink(log_file, split = TRUE)
message_log_con <- file(log_file, open = "at")
sink(message_log_con, type = "message")

tryCatch({

  cat("Hashimoto PANoptosis secondary analysis\n")
  cat("Date:", as.character(Sys.time()), "\n")
  cat("R version:", R.version.string, "\n\n")

  expression_file <- "input/supplementary/original_study/bulk_expression_with_stats.csv"
  immune_file <- "input/supplementary/immune_scores_with_metadata.csv"
  gene_file <- "signatures/panoptosis_candidates.txt"

  required_files <- c(expression_file, immune_file, gene_file)
  missing_files <- required_files[!file.exists(required_files)]
  if (length(missing_files)) {
    stop("Missing input file(s): ", paste(missing_files, collapse = "; "))
  }

  candidate_genes <- trimws(readLines(gene_file, warn = FALSE))
  candidate_genes <- candidate_genes[nzchar(candidate_genes)]

  expr <- read.csv(expression_file, check.names = FALSE)
  required_expr_cols <- c("SYMBOL", "log2FC", "pval", "qval")

  if (!all(required_expr_cols %in% names(expr))) {
    stop("Expression file must contain: ",
         paste(required_expr_cols, collapse = ", "))
  }

  expr$SYMBOL <- trimws(as.character(expr$SYMBOL))
  expr$log2FC <- suppressWarnings(as.numeric(expr$log2FC))
  expr$pval <- suppressWarnings(as.numeric(expr$pval))
  expr$qval <- suppressWarnings(as.numeric(expr$qval))

  pan <- expr[expr$SYMBOL %in% candidate_genes, , drop = FALSE]

  if (!all(candidate_genes %in% pan$SYMBOL)) {
    absent <- setdiff(candidate_genes, pan$SYMBOL)
    stop("Candidate gene(s) not found: ", paste(absent, collapse = ", "))
  }

  pan <- pan[order(pan$qval), , drop = FALSE]
  pan_final <- pan[, c("SYMBOL", "log2FC", "pval", "qval")]
  write.csv(
    pan_final,
    file.path(outdir, "tables", "PANoptosis_candidate_results.csv"),
    row.names = FALSE
  )

  p <- ggplot(pan_final, aes(x = reorder(SYMBOL, log2FC), y = log2FC)) +
    geom_col(fill = "steelblue") +
    coord_flip() +
    labs(
      title = "PANoptosis Candidate Genes in Hashimoto Thyroiditis",
      subtitle = "Published supplementary differential-expression results",
      x = "Gene",
      y = "Reported log2 fold change"
    ) +
    theme_minimal(base_size = 12)

  ggsave(
    file.path(outdir, "figures", "PANoptosis_candidate_genes.png"),
    p, width = 8, height = 5, dpi = 300
  )

  immune <- read.csv(immune_file, check.names = FALSE)

  required_immune_cols <- c("group", "anti_score", "pro_score")
  if (!all(required_immune_cols %in% names(immune))) {
    stop("Immune-score file must contain columns: ",
         paste(required_immune_cols, collapse = ", "))
  }

  immune$group <- trimws(as.character(immune$group))
  immune$anti_score <- suppressWarnings(as.numeric(immune$anti_score))
  immune$pro_score <- suppressWarnings(as.numeric(immune$pro_score))

  immune <- immune[
    immune$group %in% c("Control", "HT") &
      is.finite(immune$anti_score) &
      is.finite(immune$pro_score),
    ,
    drop = FALSE
  ]

  if (!all(c("Control", "HT") %in% unique(immune$group))) {
    stop("Both Control and HT groups are required in immune-score data.")
  }

  score_summary <- do.call(rbind, lapply(
    c("anti_score", "pro_score"),
    function(score_name) {
      do.call(rbind, lapply(c("Control", "HT"), function(g) {
        z <- immune[immune$group == g, score_name]
        data.frame(
          score = score_name,
          group = g,
          n = length(z),
          median = median(z),
          Q1 = unname(quantile(z, 0.25)),
          Q3 = unname(quantile(z, 0.75))
        )
      }))
    }
  ))

  write.csv(
    score_summary,
    file.path(outdir, "tables", "immune_score_summary.csv"),
    row.names = FALSE
  )

  tests <- do.call(rbind, lapply(
    c("anti_score", "pro_score"),
    function(score_name) {
      z <- immune[[score_name]]
      test <- wilcox.test(z ~ immune$group, exact = FALSE)
      data.frame(score = score_name, statistic = unname(test$statistic),
                 p_value = test$p.value)
    }
  ))

  tests$BH_adjusted_p <- p.adjust(tests$p_value, method = "BH")

  write.csv(
    tests,
    file.path(outdir, "tables", "immune_score_wilcoxon_tests.csv"),
    row.names = FALSE
  )

  cor_test <- cor.test(
    immune$anti_score,
    immune$pro_score,
    method = "spearman",
    exact = FALSE
  )

  cor_result <- data.frame(
    method = "Spearman",
    rho = unname(cor_test$estimate),
    p_value = cor_test$p.value,
    n = nrow(immune)
  )

  write.csv(
    cor_result,
    file.path(outdir, "tables", "immune_score_correlation.csv"),
    row.names = FALSE
  )

  for (score_name in c("anti_score", "pro_score")) {
    p_score <- ggplot(
      immune,
      aes(x = group, y = .data[[score_name]], fill = group)
    ) +
      geom_boxplot(outlier.shape = NA, alpha = 0.7) +
      geom_jitter(width = 0.12, alpha = 0.5) +
      labs(title = paste(score_name, "by group"),
           x = "Group", y = score_name) +
      theme_minimal(base_size = 12) +
      theme(legend.position = "none")

    ggsave(
      file.path(outdir, "figures", paste0(score_name, "_by_group.png")),
      p_score, width = 6, height = 5, dpi = 300
    )
  }

  writeLines(
    capture.output(sessionInfo()),
    file.path(outdir, "logs", "session_info.txt")
  )

  cat("\nAnalysis completed successfully.\n")
  cat("Note: Published expression statistics were reused; DESeq2 was not run.\n")
  cat("Note: Immune-score analyses use the supplied score values.\n")

}, error = function(e) {
  message("PIPELINE ERROR: ", conditionMessage(e))
  stop(e)
}, finally = {
  while (sink.number(type = "message") > 0) sink(type = "message")
  close(message_log_con)
  while (sink.number() > 0) sink()
})

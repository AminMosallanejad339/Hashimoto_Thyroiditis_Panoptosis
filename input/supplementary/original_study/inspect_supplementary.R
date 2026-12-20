library(readxl)

files <- list.files(
  pattern = "\\.xlsx$",
  full.names = TRUE
)

output <- "supplementary_inspection.txt"

sink(output)

for (f in files) {
  cat("\n\n====================================\n")
  cat("FILE:", basename(f), "\n")
  cat("====================================\n")

  sheets <- excel_sheets(f)

  for (s in sheets) {
    cat("\n--- SHEET:", s, "---\n")

    d <- read_excel(f, sheet = s)

    cat("Dimensions:", nrow(d), "rows x", ncol(d), "columns\n")
    cat("Column names:\n")
    print(names(d))

    cat("\nFirst 4 rows:\n")
    print(head(d, 4))
  }
}

sink()
cat("Inspection saved to:", output, "\n")
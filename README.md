# Secondary Analysis of Bulk RNA-seq and PANoptosis Candidate Genes in Hashimoto Thyroiditis

![PANoptosis candidate genes](PANoptosis_candidate_genes.png)

## 1. Project Overview

This project presents a secondary analysis of published thyroid bulk RNA-seq results and immune-score data related to Hashimoto thyroiditis (HT).

The main focus is to investigate immune-score differences between HT and non-HT samples and to examine five selected PANoptosis-related candidate genes:

- AIM2
- ZBP1
- NLRP6
- MLKL
- FAS

The project uses published supplementary datasets and statistical results. It does not represent an independent reprocessing of raw FASTQ files.

## 2. Background

### Hashimoto Thyroiditis

Hashimoto thyroiditis is an autoimmune disease characterized by immune-mediated inflammation of the thyroid gland. Immune-cell infiltration and inflammatory processes can contribute to thyroid tissue damage and impaired thyroid function.

### PANoptosis

PANoptosis is an inflammatory regulated-cell-death framework involving interconnected molecular features of:

- Pyroptosis
- Apoptosis
- Necroptosis

PANoptosis-related genes are of interest because they may connect inflammatory signaling with regulated cell death.

However, differential gene expression alone does not demonstrate that PANoptosis is functionally activated.

### Bulk RNA-seq

Bulk RNA sequencing measures transcript abundance across a tissue sample containing multiple cell types. Consequently, observed expression differences may reflect changes in cell composition, gene regulation within cells, or both.

## 3. Project Objectives

1. Organize published bulk thyroid RNA-seq supplementary data.
2. Compare anti-score and pro-score distributions between HT and non-HT samples.
3. Evaluate the association between anti-score and pro-score.
4. Extract published differential-expression statistics for five PANoptosis-related candidate genes.
5. Visualize the reported log2 fold changes.
6. Document the results and limitations in a reproducible project structure.

## 4. Data Sources

The project uses data associated with:

- HRA001684: thyroid bulk RNA-seq dataset.
- Official HRA sample metadata.
- Published supplementary immune-score data.
- Published supplementary bulk-expression and differential-expression results.

The official bulk sample metadata prepared for the project contains:

| Group | Number of samples |
|---|---:|
| Hashimoto thyroiditis (HT) | 16 |
| Non-HT controls | 50 |
| Total | 66 |

The supplementary expression workbook contains 28,029 gene rows and 66 sample-expression columns.

## 5. Methods

### 5.1 Immune-score analysis

The following statistical methods were used:

- Wilcoxon rank-sum test for group comparisons.
- Benjamini-Hochberg adjustment for multiple testing.
- Spearman rank correlation for the association between anti-score and pro-score.
- Median and interquartile range (IQR) for descriptive summaries.

### 5.2 PANoptosis candidate-gene analysis

Five candidate genes were extracted from the published differential-expression results:

AIM2, ZBP1, NLRP6, MLKL, and FAS.

The following published statistics were examined:

- log2 fold change (log2FC)
- p-value
- adjusted p-value (q-value)

A q-value below 0.05 was considered statistically significant.

The expression values in the supplementary workbook were not independently verified as raw integer counts. Therefore, they were not treated as raw counts and were not used as input for DESeq2.

## 6. Results

### 6.1 Immune-score comparison

The immune-score analysis included 66 samples:

- 50 non-HT controls
- 16 HT samples

#### Anti-score

| Group | Median | Q1 | Q3 |
|---|---:|---:|---:|
| Control | -2.94 | -3.23 | -2.28 |
| HT | -4.19 | -5.10 | -3.72 |

Wilcoxon test:

- W = 700
- p-value = 7.419e-06
- BH-adjusted p-value = 1.4838e-05

The anti-score distributions differed significantly between groups. The HT group had a lower descriptive median.

#### Pro-score

| Group | Median | Q1 | Q3 |
|---|---:|---:|---:|
| Control | 2.11 | 1.68 | 2.58 |
| HT | 2.11 | 1.66 | 2.53 |

Wilcoxon test:

- W = 398
- p-value = 0.9821
- BH-adjusted p-value = 0.9821

No statistically significant group difference was detected for the pro-score.

#### Correlation between scores

Spearman correlation:

- rho = -0.39117
- p-value = 0.001262

This indicates a moderate negative monotonic association between the two scores. It does not establish causality.

### 6.2 PANoptosis candidate genes

The following results were extracted from the published supplementary differential-expression table.

| Gene | log2FC | p-value | q-value |
|---|---:|---:|---:|
| ZBP1 | 4.090449 | 6.50e-17 | 7.28e-15 |
| MLKL | 1.484765 | 5.24e-14 | 2.31e-12 |
| NLRP6 | 3.791783 | 6.02e-13 | 2.05e-11 |
| AIM2 | 5.415836 | 5.76e-11 | 1.24e-09 |
| FAS | 1.144165 | 3.91e-08 | 4.44e-07 |

All five candidate genes had q-values below 0.05 in the published results table.

Key observations:

- AIM2 had the largest reported log2FC.
- ZBP1 had the smallest q-value.
- All five genes had positive reported log2FC values.

The exact biological direction of the contrast must be confirmed from the original publication before describing these genes as specifically upregulated in HT.

### 6.3 Visualization

The following figure was generated:

`PANoptosis_candidate_genes.png`

It displays the reported log2 fold changes for the five selected candidate genes.

## 7. Interpretation

The immune-score results indicate a statistically significant difference in anti-score distributions between HT and non-HT samples. No significant difference was detected for the pro-score.

The five selected PANoptosis-related candidate genes showed statistically significant reported differential-expression results in the published supplementary table.

These observations support further investigation of immune-related transcriptional patterns and PANoptosis candidate genes in Hashimoto thyroiditis.

Nevertheless, transcript-level differences alone cannot establish functional PANoptosis activation. Additional pathway, protein-level, and experimental validation would be needed.

## 8. Limitations and Quality Control

1. This is a secondary analysis of published supplementary data, not an independent raw FASTQ processing pipeline.
2. The expression-value scale in the supplementary workbook was not independently confirmed as raw counts, TPM, or FPKM.
3. DESeq2 was not applied to the supplementary expression values.
4. The supplementary sample-characteristics sheet contains 65 records, whereas the expression table contains 66 sample columns.
5. Sample TT98N is present in the expression table but absent from the corresponding 65-row sample-characteristics sheet. Its group has therefore been left unassigned.
6. The exact direction of the original differential-expression contrast should be checked against the source publication.
7. The five selected genes represent a focused candidate panel, not a comprehensive PANoptosis gene signature.
8. Bulk RNA-seq cannot independently distinguish changes in cell abundance from changes in gene expression within individual cells.
9. Immune-score interpretation depends on the definitions and methods provided by the original score-generating study.

## 9. Project Files

Important outputs include:

| File | Description |
|---|---|
| `input/metadata.csv` | Official sample metadata |
| `input/supplementary/immune_scores.csv` | Published immune-score data |
| `input/supplementary/immune_scores_with_metadata.csv` | Immune scores joined with sample metadata |
| `input/supplementary/original_study/bulk_expression_with_stats.csv` | Published supplementary expression and statistics |
| `input/supplementary/original_study/bulk_sample_metadata.csv` | Supplementary sample characteristics |
| `input/supplementary/original_study/PANoptosis_candidate_genes.csv` | Five candidate genes |
| `input/supplementary/original_study/PANoptosis_final_results.csv` | Final candidate-gene results |
| `PANoptosis_candidate_genes.png` | Candidate-gene visualization |
| `Hashimoto_PANoptosis_Final_Report.docx` | Final project report |

Note: The actual location of each output depends on where it was saved during the analysis.

## 10. Conclusion

This project integrates published thyroid bulk RNA-seq supplementary results with immune-score data to investigate immune-related patterns and selected PANoptosis candidate genes in Hashimoto thyroiditis.

The anti-score differed significantly between HT and non-HT samples, while the pro-score did not show a significant group difference.

Five selected candidate genes (AIM2, ZBP1, NLRP6, MLKL, and FAS) showed positive reported log2FC values and statistically significant q-values in the published differential-expression table.

These findings provide a basis for further investigation but do not independently demonstrate PANoptosis activation.

## 11. Suggested CV Description

**Project:** Secondary Analysis of Published Bulk RNA-seq and Immune-Score Data to Prioritize PANoptosis-Related Candidate Genes in Hashimoto Thyroiditis.

**Methods:** R, bulk transcriptomic data analysis, Wilcoxon rank-sum testing, Benjamini-Hochberg correction, Spearman correlation, differential-expression result interpretation, data visualization, and reproducible reporting.

**Important distinction:** The project is a secondary analysis of published supplementary data, not an independent FASTQ-to-count RNA-seq workflow.

## 12. Recommended Future Work

- Verify the original differential-expression contrast and sample annotations.
- Resolve the missing TT98N sample metadata.
- Perform pathway enrichment analysis using a verified gene-level results table.
- Validate candidate genes in an independent dataset.
- Investigate cell-type-specific expression patterns.
- Explore protein-level evidence for PANoptosis-related mechanisms.

---

**Project status:** Secondary data analysis and candidate-gene review completed. Further validation and metadata reconciliation remain necessary before making mechanistic conclusions.
## Reproducible secondary analysis

This project uses published supplementary differential-expression statistics and supplied immune-score data for secondary analysis. It does not claim to reprocess raw FASTQ files or independently run DESeq2 on raw counts.

The reproducible script is `run_pipeline.R`. It extracts the selected PANoptosis candidate genes from the published results, creates a candidate-gene plot, summarizes the supplied anti/pro immune scores, performs Wilcoxon tests, and calculates Spearman correlation.

The expression fold-change direction should be interpreted according to the original publication's contrast definition. The score definitions and biological interpretation should follow the original study's methods.

Large source files excluded by `.gitignore` must be obtained from the cited publication and placed in their documented input locations before running the pipeline.

---

## Author

**Amin Mosallanejad**  
Independent Researcher | Bioinformatics | Data Science

### Research Interests
Bioinformatics, Computational Biology, Transcriptomics,
RNA-seq Analysis, Single-cell Analysis, and Machine Learning.

### Profiles
- GitHub: https://github.com/AminMosallanejad339
- LinkedIn: https://www.linkedin.com/in/amin-mosallanejad
- Portfolio: https://aminmosallanejad339.github.io

### Status: Work in progress (secondary analysis)

Known issues:

- TT98N group assignment unresolved (see report §4.4)
- Direction of original DE contrast pending verification
- Sensitivity analysis excluding TT98N not yet performed


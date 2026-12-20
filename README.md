# Secondary Analysis of Bulk RNA-seq Data and PANoptosis Candidate Genes in Hashimoto Thyroiditis

**Final Project Report**

**Project:** Hashimoto PANoptosis Pipeline
**Organism:** Homo sapiens
**Disease:** Hashimoto Thyroiditis (HT)
**Analysis type:** Secondary analysis of published bulk RNA-seq and immune-score data
**Pipeline execution date:** December 20, 2026

## 1. Executive Summary

Hashimoto thyroiditis (HT) is an autoimmune disease characterized by immune-mediated inflammation and destruction of thyroid tissue.

This project investigates published bulk thyroid transcriptomic results and immune-score data to identify immune-related patterns associated with HT and prioritize five PANoptosis-related candidate genes:

- AIM2
- ZBP1
- NLRP6
- MLKL
- FAS

The project is a secondary analysis of published supplementary datasets and does not represent an independent reprocessing of raw FASTQ files.

The immune-score analysis included 66 samples, consisting of 16 HT samples and 50 non-HT controls.

The anti-score distribution differed significantly between groups (Wilcoxon p = 7.419 × 10⁻⁶; BH-adjusted p = 1.4838 × 10⁻⁵). In contrast, the pro-score showed no statistically significant difference (p = 0.9821; adjusted p = 0.9821).

A moderate negative correlation was observed between anti-score and pro-score (Spearman rho = -0.39117, p = 0.001262).

All five selected PANoptosis-related candidate genes had positive reported log2 fold-change values and q-values below 0.05 in the published differential-expression table.

The reproducible R pipeline was successfully executed on December 20, 2026. Published expression statistics were reused, and DESeq2 was not applied to the supplementary expression table.

## 2. Background

### 2.1 Hashimoto Thyroiditis

Hashimoto thyroiditis is an autoimmune disorder in which immune-mediated inflammation damages thyroid tissue and may impair thyroid function.

Bulk RNA sequencing measures transcript abundance across a tissue sample containing multiple cell populations.

Consequently, observed expression differences may reflect:

- Changes in cell-type composition.
- Changes in gene expression within individual cells.
- A combination of both processes.

### 2.2 PANoptosis

PANoptosis is an inflammatory regulated-cell-death framework involving interconnected molecular features of three major cell-death pathways:

1. Pyroptosis
2. Apoptosis
3. Necroptosis

PANoptosis is not simply the sum of three independent pathways. It involves molecular interactions and coordinated cell-death mechanisms.

Differential expression of PANoptosis-related genes does not independently demonstrate PANoptosis activation. Functional and protein-level evidence is required for mechanistic conclusions.

### 2.3 Differential Expression Statistics

The log2 fold change (log2FC) represents the reported expression contrast on a base-2 logarithmic scale.

A positive log2FC indicates higher expression in the numerator group of the original study's contrast.

The exact group direction must be verified against the source paper before describing positive values as HT-upregulated.

The q-value represents a multiple-testing-adjusted p-value. Values below 0.05 are commonly considered statistically significant.

## 3. Project Objectives

The main objectives were:

1. Organize and describe the available published thyroid transcriptomic data.
2. Characterize the HT and non-HT sample groups.
3. Compare anti-score and pro-score distributions between HT and control samples.
4. Evaluate the association between anti-score and pro-score using Spearman correlation.
5. Extract published differential-expression statistics for five PANoptosis-related candidate genes.
6. Visualize immune-score patterns and candidate-gene expression statistics.
7. Establish a reproducible R-based secondary-analysis workflow.
8. Document methodological limitations and data provenance.

## 4. Data Sources and Study Cohort

### 4.1 Main Study

The project used the HRA001684 thyroid transcriptomic study and supplementary materials from the original publication.

**Main publication:**

Zhang QY et al. (2022). Lymphocyte infiltration and thyrocyte destruction are driven by stromal and immune cell components in Hashimoto's thyroiditis. *Nature Communications*, 13, 775.

DOI: https://doi.org/10.1038/s41467-022-28120-2

### 4.2 Bulk Sample Cohort

The official sample metadata contained 66 bulk thyroid samples.

| Group                 | Number of samples |
| --------------------- | ----------------- |
| Hashimoto thyroiditis | 16                |
| Non-HT controls       | 50                |
| **Total**             | **66**            |

The official metadata was obtained from the HRA001684 study records.

### 4.3 Published Supplementary Expression Data

The supplementary bulk-expression workbook contained:

- 28,029 gene rows.
- 66 sample-expression columns.
- Published log2FC values.
- Published p-values.
- Published q-values.

The expression-value scale was not independently established as raw integer counts, TPM, or FPKM.

Therefore, the supplementary expression table was not treated as a raw count matrix.

### 4.4 Sample Metadata Discrepancy

The supplementary sample-characteristics sheet contained 65 entries:

- 16 HT samples.
- 49 non-HT samples.

Sample TT98N appeared among the 66 expression columns but was absent from the corresponding 65-row sample-characteristics sheet.

Its group was therefore left unassigned in the supplementary metadata.

TT98N must not be silently classified as HT or control. Its annotation should be reconciled against the official sample and run records before sample-level reanalysis.

### 4.5 Immune-Score Data

The supplied immune-score dataset was joined to the official sample metadata.

The resulting dataset contained:

- 50 controls.
- 16 HT samples.
- 66 total samples.

The immune-score results in this report refer to this joined dataset.

## 5. Methods

### 5.1 Data Organization

The project organized the available study metadata, supplementary expression data, immune-score values, and candidate-gene statistics.

Data sources were retained separately to preserve their original provenance.

### 5.2 Immune-Score Statistical Analysis

Group differences in anti-score and pro-score were assessed using the Wilcoxon rank-sum test.

The two group-comparison p-values were adjusted using the Benjamini–Hochberg procedure.

Spearman rank correlation was used to assess the association between anti-score and pro-score.

Group medians and interquartile ranges (IQRs) were calculated descriptively.

The original methodological definitions of anti-score and pro-score have not yet been verified. Therefore, the scores are interpreted according to their supplied labels rather than as direct measurements of cell abundance or pathway activity.

### 5.3 PANoptosis Candidate-Gene Analysis

Five candidate genes were selected from the published differential-expression results:

- AIM2
- ZBP1
- NLRP6
- MLKL
- FAS

Their reported log2FC, p-value, and q-value were extracted from the supplementary bulk-expression table.

The values were not recalculated from raw integer counts.

DESeq2 was therefore not applied to this published expression table.

The five genes represent a focused candidate panel, not an exhaustive PANoptosis gene signature.

### 5.4 Reproducible R Pipeline

The project includes the following main analysis script:

```
run_pipeline.R
```

The pipeline was successfully executed on December 20, 2026.

The execution output confirmed:

- Analysis completed successfully.
- Published expression statistics were reused.
- DESeq2 was not run.
- Immune-score analyses used the supplied score values.

The latest analysis outputs are intended to be stored in:

```
results/secondary_analysis/
```

## 6. Results

### 6.1 Immune-Score Comparison

The immune-score analysis included 50 control samples and 16 HT samples.

#### 6.1.1 Descriptive Statistics

| Group   | n    | Anti median | Anti Q1 | Anti Q3 | Pro median | Pro Q1 | Pro Q3 |
| ------- | ---- | ----------- | ------- | ------- | ---------- | ------ | ------ |
| Control | 50   | -2.94       | -3.23   | -2.28   | 2.11       | 1.68   | 2.58   |
| HT      | 16   | -4.19       | -5.10   | -3.72   | 2.11       | 1.66   | 2.53   |

#### 6.1.2 Anti-Score Comparison

The Wilcoxon rank-sum test showed a statistically significant difference in anti-score distributions between HT and control samples.

- W = 700
- Raw p-value = 7.419 × 10⁻⁶
- BH-adjusted p-value = 1.4838 × 10⁻⁵

The HT group had a lower descriptive median anti-score (-4.19) compared with controls (-2.94).

**Figure 1. Anti-score by group**



![Anti-score by group](results/initial_report/01_anti_score_by_group.png)

**Figure 1.** Comparison of anti-scores between HT and control samples.

#### 6.1.3 Pro-Score Comparison

The pro-score comparison did not show a statistically significant group difference.

- W = 398
- Raw p-value = 0.9821
- BH-adjusted p-value = 0.9821

The descriptive median pro-score was 2.11 in both groups.

**Figure 2. Pro-score by group**



![Pro-score by group](results/initial_report/02_pro_score_by_group.png)

**Figure 2.** Comparison of pro-scores between HT and control samples.

#### 6.1.4 Correlation Between Anti-Score and Pro-Score

Spearman correlation showed a moderate negative association between the two scores.

- Spearman rho = -0.39117
- p-value = 0.001262

This indicates that samples with higher values of one score tended to have lower values of the other score.

**Figure 3. Anti-score and Pro-score correlation**



![Anti-score and Pro-score correlation](results/initial_report/03_score_correlation.png)

**Figure 3.** Spearman correlation between anti-score and pro-score.

#### 6.1.5 Score Distributions

The distribution plots provide an additional overview of the immune-score patterns across the study groups.

**Figure 4. Immune-score distributions**



![Score distributions](results/initial_report/04_score_distributions.png)

**Figure 4.** Distribution of immune scores across the study groups.

### 6.2 PANoptosis Candidate-Gene Results

The published differential-expression statistics for the five selected genes are presented below.

| Gene  | Reported log2FC | p-value      | q-value      |
| ----- | --------------- | ------------ | ------------ |
| ZBP1  | 4.090449        | 6.50 × 10⁻¹⁷ | 7.28 × 10⁻¹⁵ |
| MLKL  | 1.484765        | 5.24 × 10⁻¹⁴ | 2.31 × 10⁻¹² |
| NLRP6 | 3.791783        | 6.02 × 10⁻¹³ | 2.05 × 10⁻¹¹ |
| AIM2  | 5.415836        | 5.76 × 10⁻¹¹ | 1.24 × 10⁻⁹  |
| FAS   | 1.144165        | 3.91 × 10⁻⁸  | 4.44 × 10⁻⁷  |

All five candidate genes had q-values below 0.05 in the published differential-results table.

Key observations:

- AIM2 had the largest reported log2FC (approximately 5.42).
- ZBP1 had the smallest q-value (7.28 × 10⁻¹⁵).
- The largest reported effect estimate was not necessarily the most statistically significant result.

**Figure 5. PANoptosis candidate genes**



![PANoptosis candidate genes](PANoptosis_candidate_genes.png)

**Figure 5.** Reported log2 fold changes for the five selected PANoptosis candidate genes.

### 6.3 Interpretation of Candidate-Gene Results

The five selected genes showed statistically significant reported differential expression in the published supplementary table.

These findings support prioritizing the genes for further investigation.

However, transcript-level differences alone do not demonstrate:

- PANoptosis activation.
- Inflammasome assembly.
- Caspase activation.
- MLKL phosphorylation.
- Actual regulated cell death.

The exact direction of the original study's differential-expression contrast must also be verified before interpreting positive log2FC values specifically as HT-upregulated expression.

## 7. Overall Interpretation

The immune-score analysis identified a statistically significant difference in anti-score distributions between HT and non-HT samples.

No statistically significant group difference was detected for pro-score.

A moderate negative association was observed between anti-score and pro-score.

The five selected PANoptosis-related genes showed statistically significant reported differential-expression results in the original supplementary table.

Together, these findings provide a basis for prioritizing immune-related patterns and candidate genes for further investigation in Hashimoto thyroiditis.

However, the findings do not establish causality or independently demonstrate PANoptosis activation.

## 8. Limitations and Quality-Control Notes

The following limitations should be considered when interpreting the results:

1. This project is a secondary analysis of published supplementary data, not an independent FASTQ-to-count analysis.
2. The expression-value scale in the supplementary workbook was not verified as raw integer counts.
3. DESeq2 was not applied to the published expression table.
4. TT98N appears in the expression columns but is absent from the corresponding 65-row sample-characteristics sheet.
5. The group assignment of TT98N remains unresolved in the supplementary metadata.
6. The original differential-expression contrast direction should be verified before labeling positive log2FC values as HT-upregulated.
7. The five-gene panel is a focused candidate set rather than a comprehensive PANoptosis signature.
8. Bulk tissue expression is influenced by tissue composition and cannot independently distinguish changes in cell proportions from cell-intrinsic transcriptional changes.
9. The original methodological definitions of anti-score and pro-score require verification before assigning precise biological interpretations.
10. Statistical significance does not independently establish a biological mechanism.

## 9. Conclusion

This project assembled published bulk thyroid transcriptomic and immune-score supplementary data to investigate immune-related patterns and prioritize PANoptosis-related candidate genes in Hashimoto thyroiditis.

The anti-score distribution differed significantly between HT and control samples, while the pro-score did not show a statistically significant group difference.

Five selected PANoptosis-related candidate genes — AIM2, ZBP1, NLRP6, MLKL, and FAS — had positive reported log2FC values and q-values below 0.05 in the published differential-expression table.

The reproducible R pipeline was successfully executed.

These findings nominate candidate genes and immune-score patterns for further research but do not independently prove PANoptosis activation.

## 10. Reproducibility and Project Structure

The project contains the following important files and directories:

| File or directory                                            | Description                                             |
| ------------------------------------------------------------ | ------------------------------------------------------- |
| `run_pipeline.R`                                             | Reproducible R analysis script                          |
| `config/config.yml`                                          | Project configuration                                   |
| `input/HRA001684.xlsx`                                       | Official study metadata                                 |
| `input/metadata.csv`                                         | Prepared bulk sample metadata                           |
| `input/supplementary/immune_scores.csv`                      | Supplied immune-score data                              |
| `input/supplementary/immune_scores_with_metadata.csv`        | Immune scores joined to official metadata               |
| `input/supplementary/original_study/bulk_expression_with_stats.csv` | Published expression values and differential statistics |
| `input/supplementary/original_study/bulk_sample_metadata.csv` | Supplementary sample characteristics                    |
| `input/supplementary/original_study/PANoptosis_candidate_genes.csv` | Extracted candidate-gene subset                         |
| `PANoptosis_final_results.csv`                               | Final five-gene results table                           |
| `PANoptosis_candidate_genes.png`                             | PANoptosis candidate-gene chart                         |
| `results/initial_report/`                                    | Initial immune-score figures and report                 |
| `results/secondary_analysis/`                                | Latest secondary-analysis outputs                       |
| `README.md`                                                  | Project overview                                        |
| `REFERENCES.md`                                              | Bibliographic references                                |

### Pipeline Execution

The pipeline was successfully executed on December 20, 2026.

Execution messages confirmed that published expression statistics were reused and DESeq2 was not run.

The complete set of output files should be checked in `results/secondary_analysis/` before public release.

## 11. References

1. Zhang QY, Ye XP, Zhou Z, Zhu CF, Li R, Fang Y, Zhang RJ, Li L, Liu W, Wang Z, Song SY, Lu SY, Zhao SX, Lin JN, Song HD. (2022). Lymphocyte infiltration and thyrocyte destruction are driven by stromal and immune cell components in Hashimoto's thyroiditis. *Nature Communications*, 13, 775. https://doi.org/10.1038/s41467-022-28120-2
2. Wang Y, Kanneganti TD. (2021). From pyroptosis, apoptosis and necroptosis to PANoptosis: A mechanistic compendium of programmed cell death pathways. *Computational and Structural Biotechnology Journal*, 19, 4641–4657. https://doi.org/10.1016/j.csbj.2021.07.038
3. Sun X, Yang Y, Meng X, Li J, Liu X, Liu H. (2024). PANoptosis: Mechanisms, biology, and role in disease. *Immunological Reviews*, 321(1), 246–262. https://doi.org/10.1111/imr.13279
4. National Genomics Data Center. GSA-Human: HRA001684. BioProject: PRJCA007562. https://ngdc.cncb.ac.cn/gsa-human/browse/HRA001684
5. Benjamini Y, Hochberg Y. (1995). Controlling the false discovery rate: A practical and powerful approach to multiple testing. *Journal of the Royal Statistical Society: Series B*, 57(1), 289–300.


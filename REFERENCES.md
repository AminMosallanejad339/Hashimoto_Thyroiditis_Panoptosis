# References and Data Provenance

## 1. Primary Hashimoto Thyroiditis Study

Zhang QY, Ye XP, Zhou Z, Zhu CF, Li R, Fang Y, Zhang RJ,
Li L, Liu W, Wang Z, Song SY, Lu SY, Zhao SX, Lin JN,
Song HD.

Lymphocyte infiltration and thyrocyte destruction are driven
by stromal and immune cell components in Hashimoto's thyroiditis.

Nature Communications. 2022;13:775.

DOI: https://doi.org/10.1038/s41467-022-28120-2

Publisher:
https://www.nature.com/articles/s41467-022-28120-2

PubMed:
https://pubmed.ncbi.nlm.nih.gov/35140214/

Role:
- Primary biological study.
- Bulk and single-cell thyroid RNA-seq.
- Published supplementary expression results.
- Published supplementary immune-score data.

## 2. Original Data Repository

National Genomics Data Center (NGDC).
Genome Sequence Archive for Human (GSA-Human).

Study accession: HRA001684
BioProject accession: PRJCA007562

https://ngdc.cncb.ac.cn/gsa-human/browse/HRA001684

Role:
- Official study accession.
- Sample and sequencing metadata.
- Data provenance.

## 3. PANoptosis Definition and Mechanisms

Wang Y, Kanneganti TD.

From pyroptosis, apoptosis and necroptosis to PANoptosis:
A mechanistic compendium of programmed cell death pathways.

Computational and Structural Biotechnology Journal.
2021;19:4641-4657.

DOI: https://doi.org/10.1016/j.csbj.2021.07.038

PubMed:
https://pubmed.ncbi.nlm.nih.gov/34504660/

Role:
- Definition of PANoptosis.
- Relationship between pyroptosis, apoptosis and necroptosis.
- Mechanistic background for candidate-gene interpretation.

## 4. Additional PANoptosis Review

Sun X, Yang Y, Meng X, Li J, Liu X, Liu H.

PANoptosis: Mechanisms, biology, and role in disease.

Immunological Reviews. 2024;321(1):246-262.
Published online: 2023.

DOI: https://doi.org/10.1111/imr.13279

PubMed:
https://pubmed.ncbi.nlm.nih.gov/37823450/

Role:
- Additional mechanistic background.
- PANoptosis biology and disease relevance.

## 5. Statistical Methods

### Wilcoxon rank-sum test

Used for comparisons of immune-score distributions between
two independent groups.

### Spearman rank correlation

Used to assess monotonic association between anti-score
and pro-score.

### Benjamini-Hochberg procedure

Benjamini Y, Hochberg Y.

Controlling the false discovery rate:
A practical and powerful approach to multiple testing.

Journal of the Royal Statistical Society: Series B.
1995;57(1):289-300.

DOI:
https://doi.org/10.1111/j.2517-6161.1995.tb02031.x

## 6. Data Provenance

| Project data | Source |
|---|---|
| Official sample metadata | HRA001684 metadata workbook |
| Bulk expression and published statistics | Original study supplementary workbook, MOESM7 |
| Immune scores | Original study supplementary material |
| Candidate-gene statistics | Published differential-expression results in MOESM7 |

## 7. Reproducibility and Limitations

- This project is a secondary analysis of published supplementary data.
- Raw FASTQ files were not independently processed.
- The expression-value scale was not independently confirmed as raw counts, TPM or FPKM.
- DESeq2 was not applied to the supplementary expression matrix.
- The exact direction of the published log2 fold-change contrast must be verified before describing genes as upregulated in HT.
- TT98N is present in the expression matrix but absent from the inspected supplementary sample-characteristics table. Its group remains unassigned in this analysis.
- The five selected genes are a focused candidate panel, not an exhaustive PANoptosis signature.
- Bulk RNA-seq cannot independently distinguish cell abundance changes from cell-intrinsic expression changes.
- Immune-score definitions and calculation procedures must be interpreted according to the original study's methods and supplementary documentation.
- Statistical association does not establish causality or functional PANoptosis activation.

## 8. Software and Package Citations

Record the R version and package versions used for the final analysis.

In R, run:

    citation()
    sessionInfo()

Relevant packages include:
- readxl
- ggplot2
- officer

Exact package versions should be recorded after the final reproducibility check.

## 9. Data and Copyright Notice

The MIT license in this repository applies to original project code,
unless otherwise stated.

It does not automatically relicense third-party datasets,
supplementary files, article figures or other copyrighted material.

The primary article is published under a Creative Commons
Attribution 4.0 International License. Users should check the
article's license statement and any third-party material notices.

Users must consult the original data repository terms and
applicable conditions before redistributing source data
or supplementary files.

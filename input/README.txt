Input contract
==============

1) counts.tsv
- Tab-delimited text; .gz is also accepted if you change the config path.
- First column: gene symbol (e.g. AIM2), named gene_id by default.
- Remaining columns: samples; column names must match metadata sample_id values.
- Values must be non-negative integer raw counts, not TPM, FPKM, CPM, or log values.
- One row per gene symbol. Resolve duplicated symbols before running.

2) metadata.csv
- CSV with at least sample_id and group columns.
- group must contain exactly the configured control_level and case_level.
- Each group must have at least two biological replicates; more are strongly preferred.
- Add covariates only when they are documented and included in config.yml.

Example:
sample_id,group
S01,Control
S02,Control
S03,HT
S04,HT

The examples above are illustrative only, not HRA001684 sample identifiers.

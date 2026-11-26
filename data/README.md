# Data

Data files are not tracked in this repository. Place the input files below in this folder before running the analyses; the notebooks read them with paths relative to their own folder (`../../data/...`).

## Study data

| File | Description | Source |
|---|---|---|
| `fastq/<library>_R1.fastq.gz`, `fastq/<library>_R2.fastq.gz` | LARRY barcode enrichment reads per 10x library | _deposit pending_ |
| `full_larry_data.h5ad` | Processed scRNA-seq of all conditions with LARRY clone IDs (198,845 cells); input to metacloning and Fig. 1 | _deposit pending_ |
| `chronoclone_proccessed_larry_data.h5ad` | Subset used for the clonal analyses (21,858 cells), with ChronoClone metaclone labels and TSA/TST labels (`sim_A`, `sim_E`) | _deposit pending_ |
| `clone_table_control.csv`, `clone_table_anisomycin.csv`, `clone_table_emetine.csv` | Per-clone cell-type composition by day, normalised per sample, for trajectory similarity scoring | _deposit pending_ |

## External data (`external/`)

| File or folder | Description | Used in |
|---|---|---|
| `dahlin2018_mouse_hspc.h5ad` | Mouse haematopoietic landscape (Dahlin et al. 2018) | Fig. 5B |
| `human_cd34_lifespan.h5ad` | Human CD34+ cells across the lifespan | Fig. 5C–D |
| `calr_mouse_hspc.h5ad` | Calr mutant and wild-type mouse HSPCs | Fig. 6A–B |
| `GSE117826/` | GoT data, CALR-mutant patients (Nam et al. 2019); downloaded by the notebook | Fig. 6C, Supp. Fig. 6A |
| `GSE75478/` | Human HSPC reference (Velten et al. 2017); downloaded by the notebook | Fig. 6C, Supp. Fig. 6A |
| `dba/GSE156441_main_processed_cell_metadata.csv`, `dba/DBA_signature_expression.csv` | Diamond-Blackfan anaemia bone marrow progenitors (Iskander et al. 2021; GSE156441); built with `analysis/05_preleukaemia_and_ribosomopathy/dba_inputs/` | Fig. 6D–F |

The trained TSA/TST classifier is tracked in the repository at [`analysis/04_classifier_and_conservation/tsa_tst_classifier.pkl`](../analysis/04_classifier_and_conservation/tsa_tst_classifier.pkl).

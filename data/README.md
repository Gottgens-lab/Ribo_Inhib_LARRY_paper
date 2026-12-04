# Data

Data files are not tracked in this repository. Place the input files below in this folder before running the analyses; the notebooks read them with paths relative to their own folder (`../../data/...`).

## Study data

The study data are deposited in GEO under accession [GSE341721](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE341721).

| File | Description | Source |
|---|---|---|
| `fastq/<library>_R1.fastq.gz`, `fastq/<library>_R2.fastq.gz` | LARRY barcode enrichment reads per 10x library | GEO GSE341721 |
| `full_larry_data.h5ad` | Processed scRNA-seq of all conditions with LARRY clone IDs (198,845 cells); input to metacloning and Fig. 1 | GEO GSE341721 |
| `chronoclone_proccessed_larry_data.h5ad` | Subset used for the clonal analyses (21,858 cells), with ChronoClone metaclone labels and TSA/TST labels (`sim_A`, `sim_E`) | GEO GSE341721 |
| `clone_table_control.csv`, `clone_table_anisomycin.csv`, `clone_table_emetine.csv` | Per-clone cell-type composition by day, normalised per sample, for trajectory similarity scoring | GEO GSE341721 |

## External data (`external/`)

| File or folder | Description | Used in |
|---|---|---|
| `dahlin2018_mouse_hspc.h5ad` | Mouse haematopoietic landscape (Dahlin et al. 2018; GEO [GSE107727](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE107727)) | Fig. 5B |
| `human_cd34_lifespan.h5ad` | Human CD34+ CITE-seq atlas from yolk sac and foetal liver to aged bone marrow (26 donors; 98,266 cells), with the RNA processing and cell-type annotation of Ly et al. 2026 (*bioRxiv*, https://doi.org/10.64898/2026.03.04.709254). Raw counts and processed objects are in GEO [GSE247738](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE247738) (Lidonnici et al. 2025) | Fig. 5C–D |
| `calr_mouse_hspc.h5ad` | Lin⁻ c-Kit⁺ (LK) cells of Calr del52 homozygous and wild-type mice (two mice per genotype, experiments SLX14832 and SLX18580; 23,580 cells) as processed in the preleukaemic mouse cell atlas (Isobe et al. 2023): projected onto the Dahlin et al. 2018 landscape, with cell types (`celltype`) transferred from it. The processed data are distributed through the [atlas web portal](https://gottgens-lab.stemcells.cam.ac.uk/preleukemia_atlas/); raw counts are in GEO [GSE227026](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE227026) (GSM7090140–GSM7090143). The same libraries were first published by Prins et al. 2020 (GEO [GSE160466](https://www.ncbi.nlm.nih.gov/geo/query/acc.cgi?acc=GSE160466)) | Fig. 6A–B |
| `GSE117826/` | GoT data, CALR-mutant patients (Nam et al. 2019); downloaded by the notebook | Fig. 6C, Supp. Fig. 6A |
| `GSE75478/` | Human HSPC single-cell RNA-seq with FACS index data (Velten et al. 2017), used to label the GoT cells; downloaded by the notebook | Fig. 6C, Supp. Fig. 6A |
| `dba/GSE156441_main_processed_cell_metadata.csv`, `dba/DBA_signature_expression.csv` | Diamond-Blackfan anaemia bone marrow progenitors (Iskander et al. 2021; GSE156441); built with `analysis/05_preleukaemia_and_ribosomopathy/dba_inputs/` | Fig. 6D–F |

The trained TSA/TST classifier is tracked in the repository at [`analysis/04_classifier_and_conservation/tsa_tst_classifier.pkl`](../analysis/04_classifier_and_conservation/tsa_tst_classifier.pkl).

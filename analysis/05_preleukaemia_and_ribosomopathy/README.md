# Pre-leukaemic states and ribosomopathy

**Figures:** Fig. 6, Supp. Fig. 6

## Notebooks

| Notebook | Panels |
|---|---|
| [`fig6_preleukaemia_and_dba.ipynb`](fig6_preleukaemia_and_dba.ipynb) | Fig. 6A–F, Supp. Fig. 6A |

The notebook was run from start to finish on the files in `data/`.

- **Fig. 6A–B: Calr del52 mouse model (LK cells from the preleukaemic mouse cell atlas, Isobe et al. 2023; GEO GSE227026; libraries first published by Prins et al. 2020, GEO GSE160466).** HSC labels (transferred from the Dahlin et al. 2018 landscape in that atlas) on the UMAP, then TST scores per dataset (S1 = SLX14832, S2 = SLX18580) standardised to the wild-type cells of that dataset; two-sided Mann–Whitney U within each dataset.
- **Fig. 6C and Supp. Fig. 6A: CALR-mutant patients (GoT; Nam et al. 2019).** GoT cells are mapped with `sc.tl.ingest` to the Velten et al. 2017 data (GEO GSE75478), in which clusters with high CD34 index signal are labelled HSC/progenitor. TST scores standardised to the wild-type cells of each patient in the mapped HSC/progenitor compartment; mutant vs wild-type by two-sided Mann–Whitney U per patient, uncorrected. Type 1: ET01, ET03, ET04, ET05, MF02, MF03; type 2: ET02, MF04, MF05.
- **Fig. 6D–F: Diamond-Blackfan anaemia (Iskander et al. 2021).** Cell types, TST score of HSC/MPP cells in healthy donors vs DBA patients (cells as the unit), and TSA-like/TST-like HSC/MPP cells per group.

## DBA inputs

`dba_inputs/` builds the two DBA input files from the authors' SingCellaR objects ([Zenodo 10.5281/zenodo.5167626](https://doi.org/10.5281/zenodo.5167626)):

1. `extract_signature.py` maps the classifier genes to human orthologs with MyGene.info and writes `human_signature_genes.txt` and `human_active_genes.txt` (both included here).
2. `export_datasets.R` writes the cell metadata, cell types and UMAP coordinates (`GSE156441_main_processed_cell_metadata.csv`).
3. `export_signature_expression.R` writes the normalised expression of the signature genes per cell (`DBA_signature_expression.csv`).

Copy the two CSV files to `data/external/dba/`.

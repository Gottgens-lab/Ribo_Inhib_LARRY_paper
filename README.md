# Ribo_Inhib_LARRY_paper

Analysis code for *Translation Stress Tolerance Shapes Haematopoietic Stem Cell Clonal Fitness* (Rubio-Lara et al., in preparation).

Barcoded mouse HSPCs expanded in PVA split cultures were tracked by scRNA-seq on days 0, 4, 9 and 15 under control, anisomycin and emetine conditions. The analyses cover ChronoClone metaclone classification, trajectory scoring of treated clones, characterisation of translation-stress-affected (TSA) and translation-stress-tolerant (TST) clones, the rank-based TSA/TST classifier and its projection onto external datasets.

Clonal trajectories are analysed with ChronoClone, which is maintained as a separate package:

- **ChronoClone package:** https://github.com/hiromitsuhari/ChronoClone (version 0.1.0 is used here)
- **ChronoClone method paper:** Harimoto H, Zheng W, Gottgens B, Barile M, Wilson NK. ChronoClone links temporal clonal behavior to lineage output and perturbation responses. *bioRxiv* (2026). https://doi.org/10.64898/2026.11.24.768931

## Analyses

| Folder | Figures | Analysis |
|---|---|---|
| [`00_larry_barcode_qc`](analysis/00_larry_barcode_qc/) | all clonal figures | LARRY barcode extraction, QC and clone calling for every library |
| [`00_scrnaseq_overview`](analysis/00_scrnaseq_overview/) | Fig. 1, Supp. Fig. 1F, Supplementary Data | Cell types, day 15 composition, pseudobulk DE per cell type, mitochondrial read counts |
| [`01_control_metaclones`](analysis/01_control_metaclones/) | Fig. 2 | Clone persistence, metaclones in the control arm, day 0 transcriptional programmes, RepopSig |
| [`02_treatment_clonal_response`](analysis/02_treatment_clonal_response/) | Fig. 3, Supp. Fig. 3 | Density UMAPs of treated clones, clone output over time |
| [`03_tsa_tst_axis`](analysis/03_tsa_tst_axis/) | Fig. 4, Supp. Fig. 4 | Trajectory similarity scores, TSA/TST labels, TSA vs TST differential expression, agreement between drugs |
| [`04_classifier_and_conservation`](analysis/04_classifier_and_conservation/) | Fig. 5, Supp. Fig. 5, Supp. Table 1 | Bootstrap DE, ElasticNet classifier, projection onto mouse and human haematopoiesis and the human lifespan |
| [`05_preleukaemia_and_ribosomopathy`](analysis/05_preleukaemia_and_ribosomopathy/) | Fig. 6, Supp. Fig. 6 | Calr mouse model, CALR-mutant patients, Diamond-Blackfan anaemia |

Each figure notebook has one section per panel, ending in the cell that draws it. Final colours and labels were set in the figure files, so the plots match the published panels in content but not always in styling. Each folder's README lists its notebooks and inputs.

## Figure panels

Notebook paths are relative to `analysis/`.

| Panel | Notebook |
|---|---|
| Fig. 1B, 1C; Supp. Fig. 1F; Supplementary Data (mitochondrial counts) | `00_scrnaseq_overview/fig1_scrnaseq_overview.ipynb` |
| Fig. 2A, 2E | `01_control_metaclones/fig2_clone_persistence_and_modules.ipynb` |
| Fig. 2C, 2D, 2F, 2G | `01_control_metaclones/fig2_control_metaclones.ipynb` |
| Fig. 3B, 3C; Supp. Fig. 3A, 3B | `02_treatment_clonal_response/fig3_treatment_response.ipynb` (control rows of Supp. Fig. 3A: Fig. 2F) |
| Fig. 4A, 4B | `03_tsa_tst_axis/fig4_tsa_tst_axis.ipynb` |
| Fig. 4C; Supp. Fig. 4A | `03_tsa_tst_axis/fig4_supp4_de_and_drug_agreement.ipynb` |
| Fig. 5A, 5B; Supp. Fig. 5A | `04_classifier_and_conservation/fig5_classifier.ipynb` |
| Fig. 5C, 5D; Supp. Table 1 | `04_classifier_and_conservation/fig5_human_projection_and_lifespan.ipynb` |
| Fig. 6A–F; Supp. Fig. 6A | `05_preleukaemia_and_ribosomopathy/fig6_preleukaemia_and_dba.ipynb` |

Fig. 1A, 2B and 3A are schematics. Supp. Fig. 1A–E come from the spectral flow cytometry analysis and are not part of this repository.

## Setup

```bash
git clone https://github.com/Gottgens-lab/Ribo_Inhib_LARRY_paper.git
cd Ribo_Inhib_LARRY_paper

micromamba env create -f environment.yml   # or conda
micromamba activate ribo_inhib_larry
```

The environment installs ChronoClone 0.1.0 (tag [`v0.1.0`](https://github.com/hiromitsuhari/ChronoClone/tree/v0.1.0)), the version the analyses were run with, and [cbutools](https://github.com/Iwo-K/cbutools) for LARRY barcode extraction, both from GitHub.

## Data

Data files are not stored in this repository; see [`data/README.md`](data/README.md).

The trained TSA/TST classifier is included as [`analysis/04_classifier_and_conservation/tsa_tst_classifier.pkl`](analysis/04_classifier_and_conservation/tsa_tst_classifier.pkl); its contents and usage are described in that folder's README.

## License

Code is released under the [MIT License](LICENSE).

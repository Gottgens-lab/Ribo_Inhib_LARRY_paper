# scRNA-seq overview

**Figures:** Fig. 1B–C, Supp. Fig. 1F, Supplementary Data (mitochondrial read counts)

## Notebooks

| Notebook | Panels | Inputs |
|---|---|---|
| [`fig1_scrnaseq_overview.ipynb`](fig1_scrnaseq_overview.ipynb) | Fig. 1B, Fig. 1C, Supp. Fig. 1F, Supplementary Data | `data/full_larry_data.h5ad` |

The notebook reads only the parts of `full_larry_data.h5ad` each panel needs (cell metadata and UMAP, or the raw-count layer), so it does not load the full dense expression matrix.

- **Fig. 1C:** cell-type proportions per sample at day 15; mean ± SD of the three biological replicates, two-sided unpaired Student's t-test of each treatment against control.
- **Supp. Fig. 1F:** pseudobulk PyDESeq2 per cell type and day (raw counts summed per condition and biological replicate; adjusted p < 0.05 and |log2FC| > 1).
- **Supplementary Data:** mitochondrial UMI counts per cell (`n_counts × percent_mito`; `percent_mito` is stored as a fraction), treated vs control, two-sided Mann–Whitney U.

Fig. 1A is a schematic. Supp. Fig. 1A–E (inhibitor titration, spectral flow landscape, MELD differential abundance and flow population fractions) come from the spectral flow cytometry analysis and are not part of this repository.

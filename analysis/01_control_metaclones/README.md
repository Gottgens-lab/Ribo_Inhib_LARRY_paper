# Control-arm clonal tracking and metaclones

**Figures:** Fig. 2; control rows of Supp. Fig. 3A

Clone calls come from [`00_larry_barcode_qc`](../00_larry_barcode_qc/).

## Notebooks

| Notebook | Panels |
|---|---|
| [`fig2_clone_persistence_and_modules.ipynb`](fig2_clone_persistence_and_modules.ipynb) | Fig. 2A, Fig. 2E |
| [`fig2_control_metaclones.ipynb`](fig2_control_metaclones.ipynb) | Fig. 2C, Fig. 2D, Fig. 2F, Fig. 2G; control rows of Supp. Fig. 3A |
| [`01_metacloning_chronoclone.ipynb`](01_metacloning_chronoclone.ipynb) | none (method reference) |

`fig2_control_metaclones.ipynb` keeps the outputs of the original analysis run; `fig2_clone_persistence_and_modules.ipynb` was run from start to finish on the files in `data/`.

### Metacloning

The metaclones used in the paper come from the consensus clustering in `fig2_control_metaclones.ipynb`. The Fig. 2C section removes the three smallest metaclones (13, 17 and 18; 7, 5 and 2 clones) and the clones with silhouette score below −0.1, leaving 16 metaclones, labelled MC0–MC12 and MC14–MC16.

`01_metacloning_chronoclone.ipynb` runs the same steps through the [ChronoClone](https://github.com/hiromitsuhari/ChronoClone) package, as a reference for applying the method to other data.

### Fig. 2A and Fig. 2E

- **Fig. 2A** shows the 392 clones that enter consensus clustering: day 0 cells all HSC/HSPC, recovered at consecutive time points from day 0, and at least three cells.
- **Fig. 2E** uses the three clusters of the Fig. 2D dendrogram: Cluster 1 = MC5, MC9, MC10, MC14, MC16; Cluster 2 = MC0, MC2, MC3, MC4; Cluster 3 = MC1, MC6, MC7, MC8, MC11, MC12, MC15. Module scores are averaged per metaclone and compared with two-sided Mann–Whitney U tests.

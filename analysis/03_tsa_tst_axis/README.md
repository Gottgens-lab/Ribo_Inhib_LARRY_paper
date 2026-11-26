# TSA/TST axis

**Figures:** Fig. 4, Supp. Fig. 4

## Notebooks

| Notebook | Panels |
|---|---|
| [`fig4_tsa_tst_axis.ipynb`](fig4_tsa_tst_axis.ipynb) | Fig. 4A, Fig. 4B; computes the trajectory similarity z-scores and TSA/TST labels |
| [`fig4_supp4_de_and_drug_agreement.ipynb`](fig4_supp4_de_and_drug_agreement.ipynb) | Fig. 4C, Supp. Fig. 4A |

`fig4_tsa_tst_axis.ipynb` keeps the outputs of the original analysis run. Its TSA/TST label cells add the `z_score_A`, `z_score_E`, `sim_A` and `sim_E` columns to the data in memory; `data/chronoclone_proccessed_larry_data.h5ad` already contains them, and `fig4_supp4_de_and_drug_agreement.ipynb` reads them from there. `fig4_supp4_de_and_drug_agreement.ipynb` was run from start to finish on the files in `data/`.

- **TSA/TST labels:** each treated clone's trajectory similarity to its control metaclone is z-scored against the control clones of that metaclone. Clones with z > −1.282 are TST and the others TSA, separately for anisomycin (`sim_A`) and emetine (`sim_E`).
- **Fig. 4C:** Wilcoxon test between control-arm HSC/HSPCs of TST and TSA clones, all time points, with TSA as the reference (positive fold change = higher in TST).
- **Supp. Fig. 4A:** the 273 clones with a score in at least one drug. A clone not recovered in a drug counts as TSA there.

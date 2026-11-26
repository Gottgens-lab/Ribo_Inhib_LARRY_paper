# TSA/TST classifier and cross-species projection

**Figures:** Fig. 5, Supp. Fig. 5, Supplementary Table 1

## Notebooks

| Notebook | Panels |
|---|---|
| [`fig5_classifier.ipynb`](fig5_classifier.ipynb) | Fig. 5A, Fig. 5B, Supp. Fig. 5A; trains the classifier |
| [`fig5_human_projection_and_lifespan.ipynb`](fig5_human_projection_and_lifespan.ipynb) | Fig. 5C, Fig. 5D, Supplementary Table 1 |

`fig5_classifier.ipynb` keeps the outputs of the original analysis run; the Supp. Fig. 5A cells were re-run with the saved classifier. `fig5_human_projection_and_lifespan.ipynb` was run from start to finish on the files in `data/`.

- **Fig. 5A:** genes are selected by bootstrap DE between day 0 TSA and TST cells, expression is rank-normalised within each cell, and an ElasticNet logistic regression is trained on the selected genes.
- **Supp. Fig. 5A:** TSA-like = bottom 30% and TST-like = top 10% of TST scores, the percentiles at which at least 70% of labelled control cells belong to one class.
- **Fig. 5C:** human CD34+ atlas (all donors) and the LT/ST-HSC zoom; cut-offs computed within LT/ST-HSCs.
- **Fig. 5D:** per-donor TSA and TST proportions in LT/ST-HSCs of foetal liver, foetal bone marrow, paediatric, adult and aged bone marrow; cut-offs computed over these cells; two-sided Mann–Whitney U, significant pairs annotated.
- **Supplementary Table 1:** the 59 genes with non-zero coefficients, coefficient sign as in Fig. 5A (positive = TST), with the functional groups used in the manuscript.

## Classifier

[`tsa_tst_classifier.pkl`](tsa_tst_classifier.pkl) is the trained TSA/TST classifier used for every projection in Figs. 5 and 6. It is a pickled dictionary:

| Key | Contents |
|---|---|
| `gene_signature` | the 372 bootstrap-stable genes the model takes as input, in training order |
| `active_genes` | the 59 genes with non-zero coefficients (Fig. 5A) |
| `model` | scikit-learn `LogisticRegression` (ElasticNet, `C=0.05`, `l1_ratio=0.9`, `saga`) trained on within-cell rank-normalised expression |
| `normalization` | `'rank-based'` |
| `stability_info` | bootstrap selection frequency and log fold change per gene |
| `n_features`, `n_active`, `description` | summary fields |

The model predicts class 0 = TST and class 1 = TSA; the notebooks use the class 0 probability as the TST score (`tst_score`). The file was saved with scikit-learn 1.3.2, the version pinned in `environment.yml`; other versions may warn or fail to load it.

```python
import pickle
with open('tsa_tst_classifier.pkl', 'rb') as f:
    pipeline = pickle.load(f)
```

Score a new dataset with `score_adata_robust` from `fig5_classifier.ipynb`, passing `pipeline['gene_signature']`, `pipeline['active_genes']` and `pipeline['model']`. For human data, map the genes to human orthologs first, as in `fig5_human_projection_and_lifespan.ipynb`.

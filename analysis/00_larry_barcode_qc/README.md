# LARRY barcode QC and clone calling

**Figures:** used by all clonal analyses (Figs. 2–6)

## Notebooks

| Notebook | Content | Inputs |
|---|---|---|
| [`01_larry_barcode_qc_SITTB1.ipynb`](01_larry_barcode_qc_SITTB1.ipynb) | LARRY barcode QC and clone calling, library SITTB1 | `data/fastq/SITTB1_R1.fastq.gz`, `data/fastq/SITTB1_R2.fastq.gz` |

The notebook shows library SITTB1; the same notebook was run for each library (control, anisomycin and emetine) with `SITT_ID` set accordingly. LARRY barcodes are extracted from the barcode-enriched reads with `cbutools` (cutadapt), and cell–barcode pairs are filtered by read count (`min_reads = 50`), Hamming distance between barcodes (`min_hamming = 8`) and UMI count (`min_umis = 12`) before barcodes are assigned to cells.

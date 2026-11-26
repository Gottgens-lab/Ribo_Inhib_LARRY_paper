# Run in the same folder as export_datasets.R, with human_signature_genes.txt from this folder.
# Writes the expression of the classifier genes per cell; copy DBA_signature_expression.csv to data/external/dba/.

# Load the datasets
library(Matrix)
load("DBA_harmony.rdata")
load("DBA_MKE.merged.louvain.rdata")

# Read the human signature genes
sig_genes <- readLines("human_signature_genes.txt")
cat("Loaded", length(sig_genes), "signature genes from text file.\n")

# Function to extract expression matrix for signature genes and save as CSV
export_expression <- function(obj, filename) {
  # Get assays slot
  assays <- attr(obj, "assays")
  xData <- attr(assays, ".xData")
  listData <- attr(get("data", envir=xData), "listData")
  mat <- listData$normalized.umi
  
  # Find overlapping genes
  all_genes <- rownames(mat)
  overlap_genes <- intersect(sig_genes, all_genes)
  missing_genes <- setdiff(sig_genes, all_genes)
  
  cat("\nProcessing object...\n")
  cat("Total genes in dataset:", length(all_genes), "\n")
  cat("Overlapping signature genes:", length(overlap_genes), "\n")
  cat("Missing signature genes:", length(missing_genes), "\n")
  
  # Subset matrix to overlapping genes
  mat_subset <- mat[overlap_genes, , drop=FALSE]
  
  # Convert to standard dense matrix and transpose so cells are rows and genes are columns
  dense_mat <- t(as.matrix(mat_subset))
  
  # Create a data frame
  df <- as.data.frame(dense_mat)
  df$Cell <- rownames(dense_mat)
  
  # Move Cell to the first column
  df <- df[, c("Cell", setdiff(colnames(df), "Cell"))]
  
  # Save to CSV
  write.csv(df, filename, row.names = FALSE)
  cat("Saved", filename, "with dimensions:", paste(dim(df), collapse=" x "), "\n")
}

# Export for main dataset
export_expression(DBA, "DBA_signature_expression.csv")

# Export for subset dataset
export_expression(DBA_MKE, "DBA_MKE_signature_expression.csv")

cat("\nDone exporting expression matrices!\n")

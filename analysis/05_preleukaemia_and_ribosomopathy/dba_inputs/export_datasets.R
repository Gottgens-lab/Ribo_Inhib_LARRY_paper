# Run in the folder holding the authors' SingCellaR objects (DBA_harmony.rdata, DBA_MKE.merged.louvain.rdata;
# Iskander et al. 2021, https://doi.org/10.5281/zenodo.5167626). Writes the cell metadata used by
# fig6_preleukaemia_and_dba.ipynb; copy GSE156441_main_processed_cell_metadata.csv to data/external/dba/.

# R script to extract and export scRNA-seq metadata and coordinates
cat("Loading datasets...\n")
load("DBA_harmony.rdata")
load("DBA_MKE.merged.louvain.rdata")

# 1. Process Main Dataset (DBA)
cat("\nProcessing Main Dataset (DBA)...\n")
meta_dba <- attr(DBA, "meta.data")
umap_df_dba <- attr(DBA, "umap.result")
fdg_dba <- attr(DBA, "fa2_graph.layout")
clust_dba <- attr(DBA, "sc.clusters")

# Convert cell IDs to character vectors to avoid factor/character mismatch
cells_meta_dba <- rownames(meta_dba)
cells_umap_dba <- as.character(umap_df_dba$Cell)
cells_fdg_dba <- rownames(fdg_dba)
cells_clust_dba <- as.character(clust_dba$Cell)

# Intersect
common_cells_dba <- intersect(intersect(cells_meta_dba, cells_umap_dba), intersect(cells_fdg_dba, cells_clust_dba))
cat("Number of aligned cells in DBA:", length(common_cells_dba), "\n")

# Align
meta_dba <- meta_dba[match(common_cells_dba, cells_meta_dba), ]
umap_df_dba <- umap_df_dba[match(common_cells_dba, cells_umap_dba), ]
fdg_dba <- fdg_dba[match(common_cells_dba, cells_fdg_dba), ]
clust_dba <- clust_dba[match(common_cells_dba, cells_clust_dba), ]

# Define cluster mapping based on Roy, Iskander, et al. / Figure 1:
map_cluster_to_celltype <- function(cl) {
  num <- as.integer(gsub("cl", "", cl))
  if (num %in% c(1, 2, 7, 8, 18, 19)) {
    return("HSC/MPP")
  } else if (num %in% c(3, 4, 12, 13)) {
    return("MyP")
  } else if (num %in% c(5, 9, 11, 17)) {
    return("LyP")
  } else if (num %in% c(6, 10)) {
    return("EP")
  } else if (num == 14) {
    return("EoMBP")
  } else if (num %in% c(15, 16)) {
    return("MKP")
  } else {
    return("Unknown")
  }
}

cell_types <- sapply(clust_dba$louvain_cluster, map_cluster_to_celltype)

# Create patient vs non-patient label (WT/Normal vs DBA Patient)
patient_status <- ifelse(meta_dba$genotype == "WT", "Normal", "DBA_Patient")
# Normal vs RPS-DBA vs RPL-DBA label
subgroup_label <- ifelse(meta_dba$genotype == "WT", "Normal", 
                         ifelse(meta_dba$genotype == "RPS", "RPS-DBA", "RPL-DBA"))

df_dba <- data.frame(
  Cell = common_cells_dba,
  UMAP_1 = umap_df_dba$UMAP1,
  UMAP_2 = umap_df_dba$UMAP2,
  FDG_1 = fdg_dba[, 1],
  FDG_2 = fdg_dba[, 2],
  Louvain_Cluster = clust_dba$louvain_cluster,
  Cell_Type = cell_types,
  Sample_ID = meta_dba$sampleID,
  Genotype = meta_dba$genotype,
  Mutation = meta_dba$mutation,
  Batch = meta_dba$batch,
  Patient_Status = patient_status,
  DBA_Subgroup = subgroup_label,
  stringsAsFactors = FALSE
)

write.csv(df_dba, "GSE156441_main_processed_cell_metadata.csv", row.names = FALSE)
cat("Exported GSE156441_main_processed_cell_metadata.csv (", nrow(df_dba), " cells)\n", sep="")

# 2. Process EP/MKP Subset (DBA_MKE)
cat("\nProcessing EP/MKP Subset (DBA_MKE)...\n")
meta_mke <- attr(DBA_MKE, "meta.data")
umap_df_mke <- attr(DBA_MKE, "umap.result")
fdg_mke <- attr(DBA_MKE, "fa2_graph.layout")
clust_mke <- attr(DBA_MKE, "sc.clusters")

# Convert cell IDs to character vectors
cells_meta_mke <- rownames(meta_mke)
cells_umap_mke <- as.character(umap_df_mke$Cell)
cells_fdg_mke <- rownames(fdg_mke)
cells_clust_mke <- as.character(clust_mke$Cell)

common_cells_mke <- intersect(intersect(cells_meta_mke, cells_umap_mke), intersect(cells_fdg_mke, cells_clust_mke))
cat("Number of aligned cells in DBA_MKE:", length(common_cells_mke), "\n")

# Align
meta_mke <- meta_mke[match(common_cells_mke, cells_meta_mke), ]
umap_df_mke <- umap_df_mke[match(common_cells_mke, cells_umap_mke), ]
fdg_mke <- fdg_mke[match(common_cells_mke, cells_fdg_mke), ]
clust_mke <- clust_mke[match(common_cells_mke, cells_clust_mke), ]

# Define sub-cluster mapping:
map_mke_cluster_to_celltype <- function(cl) {
  if (cl == "cl1") {
    return("EEP")
  } else if (cl == "cl2") {
    return("MKP")
  } else if (cl == "cl3") {
    return("LEP")
  } else if (cl == "cl4") {
    return("Ecycling")
  } else {
    return("Unknown")
  }
}

cell_types_mke <- sapply(clust_mke$merged_louvain, map_mke_cluster_to_celltype)
patient_status_mke <- ifelse(meta_mke$genotype == "WT", "Normal", "DBA_Patient")
subgroup_label_mke <- ifelse(meta_mke$genotype == "WT", "Normal", 
                             ifelse(meta_mke$genotype == "RPS", "RPS-DBA", "RPL-DBA"))

df_mke <- data.frame(
  Cell = common_cells_mke,
  UMAP_1 = umap_df_mke$UMAP1,
  UMAP_2 = umap_df_mke$UMAP2,
  FDG_1 = fdg_mke[, 1],
  FDG_2 = fdg_mke[, 2],
  Louvain_Cluster = clust_mke$louvain_cluster,
  Merged_Louvain = clust_mke$merged_louvain,
  Cell_Type = cell_types_mke,
  Sample_ID = meta_mke$sampleID,
  Genotype = meta_mke$genotype,
  Mutation = meta_mke$mutation,
  Batch = meta_mke$batch,
  Patient_Status = patient_status_mke,
  DBA_Subgroup = subgroup_label_mke,
  stringsAsFactors = FALSE
)

write.csv(df_mke, "GSE156441_EP_MKP_subset_cell_metadata.csv", row.names = FALSE)
cat("Exported GSE156441_EP_MKP_subset_cell_metadata.csv (", nrow(df_mke), " cells)\n", sep="")

cat("\nAll exports completed successfully!\n")

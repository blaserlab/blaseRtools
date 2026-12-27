# blaseRtools

This R package includes commonly used functions for R analysis in the Blaser Lab.      

## Installation

Install the latest published version from the lab's R-universe repository.

```r
install.packages(
  "blaseRtools",
  repos = c("https://blaserlab.r-universe.dev", "https://cloud.r-project.org")
)
```

## Migrating calls to `project_data()`

As of 0.0.0.9212, `project_data()` stops with migration instructions.
Install your data packages separately. In a lab project with the packages
already cached, you can use `rcommons` to add them to the project library.
Then use `projectData` to attach the installed packages by name.

```r
# Replace these example names with your data package names.
packages <- c("studyData", "referenceData")
rcommons::install(packages, mode = "cache")
# If prompted to restart R, restart before running the next line.
projectData::data_attach(c("studyData", "referenceData"), suffix = c(NA, ".ref"))
```

The `suffix` argument adds aliases for the reference collection.
Use `NA` for a collection that needs no suffix. For disk-backed Monocle 3
objects, check the data package's loading instructions. An old placeholder
`.rda` file alone cannot restore the object.

## Usage

After `library(blaseRtools)`, type `bb_` in RStudio to see available functions.

Functions related to the "Ape" and "Trace" classes are prefixed "Ape." and "Trace.", respectively.

## Function Modules

All functions are documented and have help pages which can be reviewed after installation.  Tutorials describing typical use-cases for each module of functions are linked when available.

* [scRNA-seq](pages/scRNAseq.html) 
    * bb_align
    * bb_annotate_npc
    * bb_cellmeta
    * bb_cluster_representation
    * bb_doubletfinder
    * bb_gene_dotplot
    * bb_gene_modules
    * bb_gene_pseudotime
    * bb_gene_umap
    * bb_gene_violinplot
    * bb_goenrichment
    * bb_gosummary
    * bb_load_tenx_targz
    * bb_monocle_regression
    * bb_pseudobulk_mf
    * bb_qc
    * bb_rejoin
    * bb_rowmeta
    * bb_seurat_anno
    * bb_triplecluster
    * bb_var_umap

* [Ape class](pages/Ape.html):  Programmatic methods for working with genbank files.
    * Ape.DNA
    * Ape.fasta
    * Ape.fimo
    * Ape.granges
    * Ape.save
    * Ape.setFeatures
    * bb_parseape
    * bb_make_ape_genomic
    * bb_make_ape_transcript
    
* Trace class:  A container for working with range-based data from ATAC and ChIP-seq experiments.
    * bb_buff_granges
    * bb_makeTrace
    * bb_merge_narrowpeaks
    * bb_metafeature
    * bb_plot_trace_axis
    * bb_plot_trace_data
    * bb_plot_trace_feature
    * bb_plot_trace_links
    * bb_plot_trace_model
    * bb_plot_footprint
    * bb_promoter_overlap
    * bb_read_bam
    * bb_read_narrowpeak
    * Trace.data
    * Trace.features
    * Trace.gene_model
    * Trace.links
    * Trace.plot_range
    * Trace.setFeatures
    * Trace.setLinks
    * Trace.setRange
    
* Image blinding for quantitative analysis
    * bb_blind_images
    * bb_unblind_images
    
    
    
    
    


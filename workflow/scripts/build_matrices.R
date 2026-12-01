# Authors: Kyle Gontjes
# Date: 11-30-2026
# Build element and closest-allele presence/absence matrices (isolate x feature)

log_con <- file(snakemake@log[[1]], open = "wt")
sink(log_con, type = "output"); sink(log_con, type = "message")
suppressPackageStartupMessages(library(tidyverse))

isolates <- as.character(unlist(snakemake@params[["isolates"]]))
report   <- read_tsv(snakemake@input[["report"]], col_types = cols(.default = "c"))

get_amrfinder_matrix <- function(amrfinder, isolates, col) {
  features <- sort(unique(amrfinder[[col]]))
  lapply(features, function(x) {
    isolates_with_feature <- amrfinder$genomic_id[amrfinder[[col]] == x]
    as.integer(isolates %in% isolates_with_feature)
  }) %>%
    setNames(features) %>%
    as.data.frame(check.names = FALSE) %>%
    mutate(genomic_id = isolates, .before = 1)
}

write_tsv(get_amrfinder_matrix(report, isolates, "element_symbol"),
          snakemake@output[["element_symbol_matrix"]])
write_tsv(get_amrfinder_matrix(report, isolates, "closest_allele"),
          snakemake@output[["closest_allele_matrix"]])
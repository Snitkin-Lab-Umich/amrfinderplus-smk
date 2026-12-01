# Authors: Kyle Gontjes
# Date: 11-30-2026
# Merge per-isolate AMRFinderPlus reports and add closest-allele calls

log_con <- file(snakemake@log[[1]], open = "wt")
sink(log_con, type = "output"); sink(log_con, type = "message")
suppressPackageStartupMessages(library(tidyverse))

# Merge; isolate ID from filename ({isolate}_amrfinderplus.tsv)
reports <- unlist(snakemake@input[["reports"]])
names(reports) <- str_remove(basename(reports), "_amrfinderplus\\.tsv$")
report <- map_dfr(reports, read_tsv, col_types = cols(.default = "c"), .id = "genomic_id")

# Snake-case headers ("% Coverage of reference" -> coverage_of_reference)
names(report) <- names(report) %>% str_remove("% ") %>% str_replace_all(" ", "_") %>% tolower()
report <- select(report, -any_of("name"))

# Closest allele: family-level beta-lactam hits -> closest reference allele
# Flags: ? = coverage < 100, * = identity < 100; point mutations left as reported
report <- report %>%
  mutate(
    across(c(coverage_of_reference, identity_to_reference), as.numeric),
    is_point = str_detect(subtype, "^POINT"),
    closest  = word(closest_reference_name, -1),
    rename   = !is_point & type == "AMR" & class == "BETA-LACTAM" &
               !str_detect(element_symbol, "ampC") &
               (coverage_of_reference < 100 | identity_to_reference < 100) &
               !str_detect(element_symbol, "-[^-]*[0-9][^-]*$") &
               !is.na(closest) & closest != "beta-lactamase",
    closest_allele = if_else(
      is_point, element_symbol,
      paste0(if_else(rename, paste0("bla", closest), element_symbol),
             if_else(coverage_of_reference < 100, "?", ""),
             if_else(identity_to_reference < 100, "*", "")))
  ) %>%
  select(-is_point, -closest, -rename)

write_tsv(report, snakemake@output[["report"]], na = "")
message("Isolates: ", length(reports), " | Rows: ", nrow(report),
        " | Renamed/flagged: ", sum(report$closest_allele != report$element_symbol))
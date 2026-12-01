# amrfinderplus-smk

Snakemake pipeline to generate AMRFinderPlus data from genome assembleis

## Summary

This pipeline should be run on a genome assembly to generate AMRFidnerPlus data.

In short, the pipeline performs the following steps:

- Step 0: Identify database version. We use the AMRFinderPlus (v.4.2.7) database. If you want to use a different database, please update the config file.

- Step 1: AMRFinderPlus (v4.2.7) is used to detect resistance-associated genotypes

- Step 2: Generate merged AMRFinderPlus report

- Step 3: Create two resistance-associated matrices to generate the presence/absence of genotypes across your Snakemake run. An element_symbol matrix and a variation-aware (closest_match) matrix is provided.  
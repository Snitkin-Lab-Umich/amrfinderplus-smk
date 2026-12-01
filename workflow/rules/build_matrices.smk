# Authors: Kyle Gontjes
# Date: 11-30-2026

rule build_matrices:
    input:
        report = REPORT_DIR + "/" + PREFIX + "_amrfinderplus_report.tsv",
    output:
        element_symbol_matrix = MATRIX_DIR + "/" + PREFIX + "_amrfinderplus_element_symbol_matrix.tsv",
        closest_allele_matrix = MATRIX_DIR + "/" + PREFIX + "_amrfinderplus_closest_allele_matrix.tsv",
    log:
        LOG_DIR + "/build_matrices.log",
    params:
        isolates = SAMPLES,
    benchmark:
        OUTPUT_DIR + "/benchmarks/build_matrices.tsv",
    conda:
        "../envs/r_matrices_curation.yaml"
    script:
        "../scripts/build_matrices.R"
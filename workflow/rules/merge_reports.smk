# rules/merge_reports.smk
# Authors: Kyle Gontjes
# Date: 11-30-2026

rule merge_reports:
    input:
        reports = expand(OUTPUT_DIR + "/amrfinderplus/{isolate}/{isolate}_amrfinderplus.tsv",
                         isolate=SAMPLES),
    output:
        report = REPORT_DIR + "/" + PREFIX + "_amrfinderplus_report.tsv",
    log:
        LOG_DIR + "/merge_reports.log",
    benchmark:
        OUTPUT_DIR + "/benchmarks/merge_reports.tsv",
    conda:
        "../envs/r_matrices_curation.yaml"
    script:
        "../scripts/merge_reports.R"
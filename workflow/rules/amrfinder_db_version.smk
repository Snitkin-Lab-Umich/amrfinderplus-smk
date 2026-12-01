# Authors: Kyle Gontjes
# Date: 11-30-2026

rule amrfinder_db_version:
    output:
        db_version = REPORT_DIR + "/" + PREFIX + "_amrfinderplus_db_version.txt",
    params:
        db = config["amrfinder_db"],
    log: 
        LOG_DIR + "/amrfinder_db_version.log",
    conda:
        "../envs/amrfinderplus.yaml"
    benchmark:
        OUTPUT_DIR + "/benchmarks/amrfinder_db_version.tsv",
    shell:
        """
        amrfinder -V --database {params.db} > {output.db_version}
        """
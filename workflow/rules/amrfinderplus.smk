# Authors: Kyle Gontjes
# Date: 11-30-2026

rule amrfinderplus:
    input:
        assembly = lambda wc: SAMPLE_SHEET[wc.isolate],
    output:
        amrfinderplus_report = OUTPUT_DIR + "/amrfinderplus/{isolate}/{isolate}_amrfinderplus.tsv",
    log:
        LOG_DIR + "/amrfinderplus/{isolate}.log",
    benchmark:
        OUTPUT_DIR + "/benchmarks/amrfinderplus/{isolate}.tsv",
    params:
        db    = config["amrfinder_db"],
        extra = config.get("amrfinder_args", "--plus"),
    threads: config.get("amrfinder_threads", 4)
    conda:
        "../envs/amrfinderplus.yaml" 
    shell:
        """
        amrfinder \
            --nucleotide {input.assembly} \
            --name {wildcards.isolate} \
            --database {params.db} \
            --threads {threads} \
            {params.extra} \
            --output {output.amrfinderplus_report} \
            > {log} 2>&1
        """
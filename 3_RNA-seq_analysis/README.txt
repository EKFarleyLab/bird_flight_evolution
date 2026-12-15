For Fig. 3F, Fig. 4DE, Table S3

Step 1: Download files (download_srrs.sh)
Step 2: NGmerge (run_ngmerge_and_cleanup4.sh)
Step 3: Prepare for STAR aligner with galgal7b gtf or gene models from TOGA2 (https://genome.senckenberg.de/download/TOGA2/)
      Step 3a: Modify files from TOGA2 for emu, ostrich, and rhea (modify_chr_of_Toga2_output.sh)
      Step 3b: Modify files from TOGA2 (e.g. fix_emuGTF_for_featureCounts.ipynb)
      Step 3c: genomeGenerate for STAR aligner (genomeGenerate_commands.sh)
Step 4: Run STAR, sort output BAM file, and calculate featureCounts. (e.g. rnaseq_star_run_commands_2026_emu.py)
Step 5: Calculate tpm with python script for Fig. 3F, Fig. 4E, Table S3 (analyze_featureCounts_output_2026_short.ipynb) 
Step 6: DEseq2 for Fig. 4D (e.g. preprocess_for_deseq2_emu.py, deseq_analysis_emu.py)

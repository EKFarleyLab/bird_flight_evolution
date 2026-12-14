For Fig. 1D, Table S1

Step 1: Download SRR
Step 2: NGmerge
Step 3: Bowtie2
Step 4: Post-processing of BAM to remove low quality reads and pcr duplicates
Step 5: MACS3 

ADD emu details

Step 6: Run 1_determining_all_emu-acc_regions.ipynb to process emu_accel_conserved_coordinates.tsv and determine what subset are in open chromatin at chicken HH18 and HH25
Step 7: Run 2_producing_datashet.ipynb to generate sequences that can be ordered that are in open chromatin at HH18 and HH25 in chicken limb buds
Step 8: Take random subset of regions that are in open chromatin at HH18 and HH25 in chicken limb buds -> This yields library-cnee-chicken-emu-datashet-orderedVariants-HH18FINAL.tsv

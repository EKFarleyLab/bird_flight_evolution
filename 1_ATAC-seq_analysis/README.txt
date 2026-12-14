For Fig. 1D, Table S1

Step 1: Download SRR
Step 2: NGmerge
Step 3: Bowtie2
Step 4: Post-processing of BAM to remove low quality reads and pcr duplicates
Step 5: MACS3 

ADD emu details

Step 6: Run 1_determining_all_emu-acc_regions.ipynb to process emu_accel_conserved_coordinates.tsv and determine what subset are in open chromatin at chicken HH18 and HH25
Step 7: Run 2_producing_datashet.ipynb to generate sequences that can be ordered that are in open chromatin at HH18 and HH25 in chicken limb buds using droNov.fa*. Then, take random subset of these regions in order to get library-cnee-chicken-emu-datashet-orderedVariants-HH18FINAL.tsv
*droNov.fa is a large file and can be downloaded from https://datadryad.org/dataset/doi:10.5061/dryad.v72d325 in 01_assembly\assemblies_genbank\droNov.fa

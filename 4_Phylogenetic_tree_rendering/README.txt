For Fig. 1BC
Color existing phylogenetic trees for specific enhancer elements (plot_phylo_tree_fig_1_062126.R using 26_05_31_parsing_phyloacc_output.txt). This code uses 07_cnees_phyloAcc_results/07_cnees/results/orig_v1_phyloAcc/Combined_post_Z_M2-1.txt/Combined_post_Z_M2-1.txt from https://datadryad.org/dataset/doi:10.5061/dryad.v72d325

Fig. 5B, Fig. S3, Fig. S4

Step 1: Calculate ETS affinity sums using calcETSinRegion-Final.ipynb from mCE183411_alignment_43_species.fa and Ets1_8mers.txt, producing e.g. output_183411_all250.txt
Step 2: Order ETS affinity sums using process_affinities_text_file.py taking into account species order in the tree, producing e.g. output_183411_all250_minimal_sorted.txt
Step 3: Export image of the tree with branches colored by ETS affinity (e.g. continuous_trait_tree_5B.R producing phylogeny_tree_60-26-12-02.tif)

# Steps:
# Run process_affinities_text_file.py with invert_newick_tree() to write inverted newick tree
# Run process_affinities_text_file.py with extract_tree_labels() and manually adjust resulting tree labels mapping file (make separate copy from _initial to be safe)
# Run process_affinities_text_file.py with adjust_input() to ensure data is sorted in the same order as the newick tree

require(phytools)
setwd("C:/Users/gajin/Dropbox/A__Farley Lab related things/Papers to Publish from Farley Lab/2026 12 Chicken paper with Harvard/Rendering_phylogenetic_trees_with_scott/upload/")
tree <- ape::read.tree('neut_retree_short_brlen3_inverted.tre')

# Adjust tip labels
labels_df <- read.csv("tree_label_mapping.txt", header=FALSE)
tree$tip.label<-labels_df$V2

data_df <- read.csv("output_183411_all250_minimal_sorted.txt", header=FALSE)
#named_vector <- setNames(data_df$V2, data_df$V1)
named_vector <- setNames(data_df$V2, tree$tip.label) # Use this if adjusted tip labels already
obj<-contMap(tree,named_vector, lims = c(0.4, 2.1))
#obj$cols[] <- "white" #to just plot barebones tree
inverted_obj <- setMap(obj, invert=TRUE)

tiff(filename = "phylogeny_tree_250-26-12-02.tif",width = 14,height = 7,units = "in",res = 600,compression = "lzw") #height is 7 for 5B
plot(inverted_obj) # or just this function if you want to display it in the terminal
dev.off()

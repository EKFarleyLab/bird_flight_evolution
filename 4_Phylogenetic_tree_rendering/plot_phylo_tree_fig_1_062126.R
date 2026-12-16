library(ape)
library(data.table)
library(seqinr)
library(ggplot2)
library(reshape2)

####################################
# From Scott Edwards

prepare_data <- function(tree_path = "Data/ratite/neut_ver3_final.named.mod", species_name = "Data/ratite/species_names.txt", common_name = "Data/ratite/birdname2.txt")
{
 
    tree <- read.tree(tree_path) # 43 species
    species <- tree$tip.label

    ## reorder species in the output file to be aligned with tree
    species_readin <- read.table(species_name,stringsAsFactors = F)[,1]

    node_idx <- c()
    for(node_name in tree$tip.label) # the last column edge from root ; the first 43 columns are species order the same in ape
    {
      node_idx <-c(node_idx, which(species_readin == node_name))
    }

    for(node_name in tree$node.label) # the last column edge from root ; the first 43 columns are species order the same in ape
    {
      node_idx <-c(node_idx, which(species_readin == node_name))
    }

    ## species common names
    if(!is.null(common_name))
    {
      comnam <- read.table(common_name,sep="\t", row.names = 1, stringsAsFactors = F)
      return(list("tree" = tree, "node_idx" = node_idx, "tip" = comnam[tree$tip.label,2]))
    }
    
    return(list("tree" = tree, "node_idx" = node_idx, "tip" = tree$tip.label))

}

#### Plot the acceleration pattern (posterior of substitution rate on each branch) of one element ####
## input: Z: one row from *postZ* file, posterior of Z for each branch; 0: missing(only for outgroup), 1: neutral, 2: conserved, 3: accelerated
#         treeData: output from  prepare_data
#         target_species: group of species shown in different color (e.g. phenotypically convergent species), please use the abbrev. name same as the tree
#         offset=2, posterior of Z start from the third column
## output: plot of one element

plotZPost <- function(Z, treeData, target_species=NULL, offset=3)
{

  species <- treeData$tree$tip.label
  tip.color = rep(1, length(species))
  names(tip.color) <- species
  if(!is.null(target_species)) tip.color[target_species] <- 4
  
  ratio1 = Z[2] # c_rate #offset-3
  ratio2 = Z[1] # n_rate #offset-4
 

  # color the tree by posterior mean of z
  E = length(Z)
  posterior_z <- rbind( Z[seq(offset + 2,E,by = 4)],Z[seq(offset +3,E,by = 4)], 
                        Z[seq(offset +4,E,by = 4)]) # get posterior of z
  
 
  posterior_z <- posterior_z[,treeData$node_idx]
  
  # Had to manually shift anything above 16 down because 16 is the root
  shifted_edge <- c()
  for (item in treeData$tree$edge[,2])
  {
    if (item > 16)
    {
      shifted_edge <- c(shifted_edge, item - 1)
    }
    else
    {
      shifted_edge <- c(shifted_edge, item)
    }
  }

  posterior_z <- posterior_z[,shifted_edge] # reorder z by edges
  
  
  mean_z <- colSums(posterior_z * 1:3);
  
  rbPal <- colorRampPalette(c('blue', 'red'))
  mytree= treeData$tree
  mytree$edge.length <-  mytree$edge.length*(posterior_z[1,] + posterior_z[2,] * ratio1 + posterior_z[3,]* ratio2)
  mytree$tip.label <- treeData$tip
  edge_col <- rbPal(31)[round(mean_z*30)+1-60]

  # color grey is missing
  missing = Z[seq(offset + 1,E,by = 4)]
  #print("missing")
  #print(missing)
  tip.color[missing >0] = "azure4"
  par(mar= c(2,0,0,0))
  
  # switched the physical tree, but it didn't bring the tipcolors etc with it.
  
  plot(mytree,edge.color = edge_col,tip.color = tip.color,edge.width  =3,label.offset = 0.03,no.margin =F, cex=1.1, bg=NA) #0.001
  add.scale.bar(
  x = 0, y = 0.8,              # Coordinates for placement
  length = 0.002,              # Sets the scale distance to 0.2 units
  lwd = 2,                   # Double thickness of scale line
  lcol = "black",         # Dark blue scale bar line
  col = "black",               # Red text
  cex = 0.8,                 # 80% of normal text size
  font = 2                   # Bold font for text
  )
  
}
##########################

# Read the tree file (Newick format)
setwd("C:/Users/gajin/Dropbox/A__Farley Lab related things/Papers to Publish from Farley Lab/2026 12 Chicken paper with Harvard/Rendering_phylogenetic_trees_with_scott/")

# Try reading in species

postZ <- fread("C:/Users/gajin/Downloads/07_cnees_phyloAcc_results/07_cnees/results/orig_v1_phyloAcc/Combined_post_Z_M2-1.txt/Combined_post_Z_M2-1.txt", header=T, check.names = F) 

#id = 'mCE183411'
id = 'mCE508207'
if (id == 'mCE508207'){
treeData <- prepare_data(tree_path = "Nuc508207_2mod-ancestral_galGal.phy.treefile", species_name = "26_05_31_parsing_phyloacc_output.txt", common_name = NULL)
} else if (id == 'mCE183411') {treeData <- prepare_data(tree_path = "Nuc183411_15mod-ancestral.phy.treefile", species_name = "26_05_31_parsing_phyloacc_output.txt", common_name = NULL)
}

postZ <- fread("C:/Users/gajin/Downloads/07_cnees_phyloAcc_results/07_cnees/results/orig_v1_phyloAcc/Combined_post_Z_M2-1.txt/Combined_post_Z_M2-1.txt", header=T, check.names = F) 


targets = c("droNov","casCas","aptHaa","aptOwe","aptRow","aptFor","rheAme","rhePen","eudEle","notPer","cryCin","tinGut","anoDid","strCam","galGal")

Z = unlist(postZ[postZ$`Locus ID` == id, -1]) # get the posteriors of conservation states
plotZPost(Z, treeData, target_species=targets, offset=5) 


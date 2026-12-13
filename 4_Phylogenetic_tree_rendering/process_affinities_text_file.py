# -*- coding: utf-8 -*-
"""
Created on Sun Jul  5 08:41:56 2026

@author: gajin
"""

import pandas as pd
import re
from Bio import Phylo

# Extract the tree labels to a nice list so that a mapping can be created to actual label names
def extract_tree_labels(tree_filename, write_output=True):
    with open(tree_filename, 'r') as f:
        s = f.read()
        m = re.findall("[a-zA-Z]+", s)
        if write_output:
            separator = ",chicken\n"
            with open("tree_label_mapping_initial.txt", 'w') as f_out:
                f_out.write(separator.join(m)) # Initially use chicken as placeholder
                f_out.write(separator)
        return m

# Reduce the text file to just 2 columns to be loaded more easily in R
def adjust_input(tree_filename):
    filename_prefix = 'output_183411_first200'
    df = pd.read_csv(filename_prefix + '.txt', sep=',')
    species_col = 'Unnamed: 0'
    # Sort names to match tree
    tree_labels = extract_tree_labels(tree_filename, write_output=False)
    print(df.head())
    df[species_col] = pd.Categorical(df[species_col], categories=tree_labels, ordered=True)
    sorted_df = df.sort_values(species_col)
    print(sorted_df.head())
    sorted_df.to_csv(filename_prefix + '_minimal_sorted.txt', columns=[species_col, 'sum_column'], header=None, index=False)
    
############## 
def invert_clade(clade):
    """
    Recursively reverse the list of child clades for every node.
    """
    if clade.clades:
        # Reverse the order of child clades
        clade.clades.reverse()
        
        # Recurse through all children
        for child in clade.clades:
            invert_clade(child)

def invert_newick_tree(newick_file, out_file):
    """
    Takes a Newick string, inverts its topology, and returns a new inverted Newick string.
    """
    # Parse the Newick string into a Tree object
    tree = Phylo.read(newick_file, "newick")
    
    # Invert the tree starting from the root
    invert_clade(tree.root)
    
    # Export back to Newick format string
    Phylo.write(tree, out_file, "newick")
    

if __name__ == '__main__':
    #invert_newick_tree("neut_retree_short_brlen3.tre", "neut_retree_short_brlen3_inverted.tre")       
    #extract_tree_labels("neut_retree_short_brlen3_inverted.tre")
    adjust_input("neut_retree_short_brlen3_inverted.tre")
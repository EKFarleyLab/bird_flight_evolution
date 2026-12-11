# -*- coding: utf-8 -*-
"""
Created on Sun May 17 14:39:30 2026

@author: gajin
"""

import pandas as pd

base_path = "C:/Users/gajin/Dropbox/A__Farley Lab related things/Bioinformatics/chickens/"

def preprocess_for_deseq():
    #srr_files = ["SRR10059693-counts.txt", "SRR10059694-counts.txt", "SRR10059695-counts.txt", "SRR10059696-counts.txt", "SRR35762818-counts.txt", "SRR35762817-counts.txt", "SRR35762816-counts.txt"]
    #srr_files = ["SRR10059693-counts.txt", "SRR10059694-counts.txt", "SRR10059695-counts.txt", "SRR10059696-counts.txt", "SRR10059705-counts-toga2.txt", "SRR10059706-counts-toga2.txt", "SRR10059707-counts-toga2.txt", "SRR10059708-counts-toga2.txt"]
    srr_files = ["SRR10059693-counts.txt", "SRR10059694-counts.txt", "SRR10059695-counts.txt", "SRR10059696-counts.txt", "SRR10059697-counts.txt", "SRR10059698-counts.txt", "SRR10059699-counts.txt", "SRR10059700-counts.txt"]
    #label_prefixes = ["chi","chi","chi","chi","emu", "emu", "emu"]
    #label_prefixes = ["chi","chi","chi","chi","emu","emu","emu","emu"]
    label_prefixes = ["chiFL","chiFL","chiFL","chiFL","chiHL","chiHL","chiHL","chiHL"]
    #srr_types = ["single-read","single-read","single-read","single-read","paired-end","paired-end","paired-end"]
    srr_types = ["single-read","single-read","single-read","single-read","single-read","single-read","single-read","single-read"]
    
    count_matrix = pd.DataFrame()
    for i, srr_file in enumerate(srr_files):
        df = pd.read_csv(base_path + srr_file, sep='\t', header=1)
        label = label_prefixes[i] + srr_file.split('-')[0]
        geneid_to_count = pd.DataFrame({"Geneid": df["Geneid"], label: df[df.columns[-1]]})
        if len(count_matrix) > 0:
            count_matrix = count_matrix.merge(geneid_to_count, on="Geneid")
        else:
            count_matrix = geneid_to_count
    count_matrix = count_matrix.set_index("Geneid")
    count_matrix.to_csv("count_matrix.tsv", sep='\t')
    
    # Also make coldata
    coldata = pd.DataFrame({"col_name": list(count_matrix.columns), "condition": label_prefixes, "type": srr_types})
    coldata = coldata.set_index("col_name")
    coldata.to_csv("coldata.tsv", sep='\t')

# Move over to R

#preprocess_for_deseq()


# Analyze deseq output
geneids = ["ENSGALG00010010659", "ENSGALG00010015111", "ENSGALG00010004385", "ENSGALG00010027561", "ENSGALG00010010712", "ENSGALG00010012188", "ENSGALG00010016209", "ENSGALG00010022959", "ENSGALG00010020246", "ENSGALG00010028549", "ENSGALG00010013174", "ENSGALG00010028869", "ENSGALG00010020285", "ENSGALG00010022967", "ENSGALG00010018887", "ENSGALG00010007698", "ENSGALG00010009683", "ENSGALG00010001858"]
ADAMTS_labels = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 13, 14, 15, 17, 18, 19, 20]
deseq_results = pd.read_csv(base_path + "deseq_output_chi.csv", sep=",", index_col=0)

for i, geneid in enumerate(geneids):
    print(geneid + ", " + str(ADAMTS_labels[i]) + ", " + str(deseq_results.loc[geneid, :]))

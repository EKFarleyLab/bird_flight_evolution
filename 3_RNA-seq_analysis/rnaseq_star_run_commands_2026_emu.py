# -*- coding: utf-8 -*-
"""
Created on Sat Nov 15 09:37:04 2025

@author: gajin
"""

import subprocess

def align_reads_to_genome(SRR_suffix):
    command = base_dir + "/tools/STAR_2.7.11a/Linux_x86_64_static/STAR --runThreadN 4 --genomeDir " + base_dir + "/TBX18_seq/2026_bDroNov1.hap1_genome/GenomeDir/ --readFilesIn /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/SRR{}_noadapters_1.fastq /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/SRR{}_noadapters_2.fastq --outFileNamePrefix ".format(SRR_suffix, SRR_suffix) + "/tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR{}/ --outSAMtype BAM Unsorted --outReadsUnmapped Fastx".format(SRR_suffix)
    print(command)
    output = subprocess.run(command, capture_output=True, shell=True)
    with open("STAR_mapping_reads_output_{}.log".format(SRR_suffix), 'w') as f:
        f.write(str(output))
        
def sort_bam(SRR_suffix):
    command = base_dir + "/tools/samtools_installed/bin/samtools sort /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR{}/Aligned.out.bam -o ".format(SRR_suffix) + "/tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR{}/Aligned_sorted{}.out.bam".format(SRR_suffix, SRR_suffix)
    print(command)
    output = subprocess.run(command, capture_output=True, shell=True)
    print(output)
    
def run_featureCounts_chick(SRR_suffix):
    command = base_dir + "/tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/GCF_016699485.2_bGalGal1.mat.broiler.GRCg7b_genomic.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR{}-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 ".format(SRR_suffix) + "/tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR{}/Aligned_sorted{}.out.bam".format(SRR_suffix, SRR_suffix)
    print(command)
    output = subprocess.run(command, capture_output=True, shell=True)
    print(output)
    
def run_featureCounts_emu(SRR_suffix):
    command = base_dir + "/tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/2026_bDroNov1.hap1_genome/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR{}-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 ".format(SRR_suffix) + "/tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR{}/Aligned_sorted{}.out.bam".format(SRR_suffix, SRR_suffix)
    print(command)
    output = subprocess.run(command, capture_output=True, shell=True)
    print(output)
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762816-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762816/Aligned_sorted35762816.out.bam"
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762817-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762817/Aligned_sorted35762817.out.bam"
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762818-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762818/Aligned_sorted35762818.out.bam"

#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762823-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762823/Aligned_sorted35762823.out.bam"
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762824-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762824/Aligned_sorted35762824.out.bam"
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762826-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762826/Aligned_sorted35762826.out.bam"
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762819-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762819/Aligned_sorted35762819.out.bam"
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762820-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762820/Aligned_sorted35762820.out.bam"
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762822-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762822/Aligned_sorted35762822.out.bam"
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762802-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762802/Aligned_sorted35762802.out.bam"
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762827-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762827/Aligned_sorted35762827.out.bam"
#"./tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a /tscc/lustre/ddn/scratch/gajindal/scratch/gtf/query_annotation-bDroNov1.hap1-fixed2.gtf -o /tscc/lustre/ddn/scratch/gajindal/scratch/FC_output/SRR35762828-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR35762828/Aligned_sorted35762828.out.bam"


def run_featureCounts_greaterRhea(SRR_suffix):
    command = base_dir + "/tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a " + base_dir + "/TBX18_seq/2026_rheAme1_genome/query_annotation-rheAme1.gtf -o " + base_dir + "/TBX18_seq/2026_rheAme1_genome/SRR{}-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 ".format(SRR_suffix) + "/tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR{}/Aligned_sorted{}.out.bam".format(SRR_suffix, SRR_suffix)
    print(command)
    output = subprocess.run(command, capture_output=True, shell=True)
    print(output)

def run_featureCounts_chileanTinamou(SRR_suffix):
    command = base_dir + "/tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a " + base_dir + "/TBX18_seq/2026_notPer1_genome/query_annotation-notPer1.gtf -o " + base_dir + "/TBX18_seq/2026_notPer1_genome/SRR{}-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 ".format(SRR_suffix) + "/tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR{}/Aligned_sorted{}.out.bam".format(SRR_suffix, SRR_suffix)
    print(command)
    output = subprocess.run(command, capture_output=True, shell=True)
    print(output)

def run_featureCounts_ostrich(SRR_suffix):
    command = base_dir + "/tools/subread-2.0.6-Linux-x86_64/bin/featureCounts -p -a " + base_dir + "/TBX18_seq/2026_bStrCam1.hap1_genome/query_annotation-bStrCam1.hap1.gtf -o " + base_dir + "/TBX18_seq/2026_bStrCam1.hap1_genome/SRR{}-counts.txt --largestOverlap -t exon -g gene_id -s 0 -T 1 ".format(SRR_suffix) + "/tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/alignment_output_SRR{}/Aligned_sorted{}.out.bam".format(SRR_suffix, SRR_suffix)
    
    print(command)
    output = subprocess.run(command, capture_output=True, shell=True)
    print(output)

SRR_suffixes_c = ["35762811", "35762813", "35762825", "35762771", "35762772", "35762774", "35762784", "35762792", "35762809", "35762770", "35762814", "35762815"]
SRR_suffixes_e = ["35762816", "35762817", "35762818", "35762823", "35762824", "35762826", "35762819", "35762820", "35762822", "35762802", "35762827", "35762828"]
SRR_suffixes_r = ["35762795", "35762796", "35762821", "35762788", "35762789", "35762790", "35762791", "35762793", "35762794", "35762768", "35762769", "35762787"]
SRR_suffixes_t = ["35762783", "35762785", "35762786", "35762778", "35762779", "35762780", "35762781", "35762782", "35762805", "35762773", "35762775", "35762776", "35762777"]
SRR_suffixes_o = ["35762803", "35762804", "35762806", "35762800", "35762801", "35762810", "35762807", "35762808", "35762812", "35762797", "35762798", "35762799"]

base_dir = "/tscc/nfs/home/gajindal/farleylab_users_gajindal"

for SRR_suffix in SRR_suffixes_e:
    align_reads_to_genome(SRR_suffix)
    sort_bam(SRR_suffix)
    #run_featureCounts_chick(SRR_suffix)
    run_featureCounts_emu(SRR_suffix)
    #run_featureCounts_greaterRhea(SRR_suffix)
    #run_featureCounts_chileanTinamou(SRR_suffix)
    #run_featureCounts_ostrich(SRR_suffix)
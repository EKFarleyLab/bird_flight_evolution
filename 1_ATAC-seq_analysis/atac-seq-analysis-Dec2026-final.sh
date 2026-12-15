#!/bin/sh

conda activate python311env
 
FASTERQ_DUMP_BIN=/tscc/projects/ps-farleylab/users/gajindal/tools/sratoolkit.3.0.7-centos_linux64/bin/
NGMERGE_BIN=/tscc/projects/ps-farleylab/users/gajindal/tools/NGmerge
SAMTOOLS_DIR=/tscc/projects/ps-farleylab/users/gajindal/tools/samtools-1.18

SRR_OUTPUT_DIR=/tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA563641/
GALGALINDEXPATH=/tscc/nfs/home/gajindal/farleylab_users_gajindal/TBX18_seq/chick_genome/galgal7bindex
EMUINDEXPATH=/tscc/nfs/home/gajindal/farleylab_users_gajindal/TBX18_seq/2026_bDroNov1.hap1_genome/bDroNov1hap1index

# Download data from Current Biology 2019 paper
CHIHH18_SRR_IDS="SRR10059737 SRR10059738 SRR10059739"
EMUHH18_SRR_IDS="SRR10059746 SRR10059747 SRR10059748"
CHIHH25_SRR_IDS="SRR6713579 SRR6713585 SRR6713586"
CHICKEN_SRR_IDS="$CHIHH18_SRR_IDS $CHIHH25_SRR_IDS"
ALL_SRR_IDS="$CHIHH18_SRR_IDS $EMUHH18_SRR_IDS $CHIHH25_SRR_IDS"

DOWNLOAD_AND_RUN_BOWTIE="false"
if [ "$DOWNLOAD_AND_RUN_BOWTIE" = "true" ]; then
	for SRR_ID in $ALL_SRR_IDS
	do
		$FASTERQ_DUMP_BIN/fasterq-dump $SRR_ID -p -v -O $SRR_OUTPUT_DIR
	done

	# Use NGMerge to remove adapters
	mkdir -p $SRR_OUTPUT_DIR/NGmerge_processed
	for SRR_ID in $ALL_SRR_IDS
	do
		$NGMERGE_BIN/NGmerge -a -1 $SRR_OUTPUT_DIR/${SRR_ID}_1.fastq -2 $SRR_OUTPUT_DIR/${SRR_ID}_2.fastq -o $SRR_OUTPUT_DIR/NGmerge_processed/${SRR_ID}_NGm.fastq -u 73
	done 

	# Create bowtie2 galgal7bindex once
	# Create bowtie2 bDroNov1hap1index once

	# NOTE: bowtie2 step takes about 10 hours per SRR
	# Use bowtie2 to align trimmed reads to appropriate genome
	# Prerequisite: bowtie2 is in path, which is in a Python environment
	for CHICKENSRR in $CHICKEN_SRR_IDS
	do
		bowtie2 -x $GALGALINDEXPATH -1 $SRR_OUTPUT_DIR/NGmerge_processed/${CHICKENSRR}_NGm.fastq_1.fastq -2 $SRR_OUTPUT_DIR/NGmerge_processed/${CHICKENSRR}_NGm.fastq_2.fastq -X 2000 -p 32 | $SAMTOOLS_DIR/samtools view -b -S - | $SAMTOOLS_DIR/samtools sort - -o $SRR_OUTPUT_DIR/${CHICKENSRR}_NGm_sortedbowtie2.bam
	done
	
	for EMUSRR in $EMUHH18_SRR_IDS
	do
		bowtie2 -x $EMUINDEXPATH -1 $SRR_OUTPUT_DIR/NGmerge_processed/${EMUSRR}_NGm.fastq_1.fastq -2 $SRR_OUTPUT_DIR/NGmerge_processed/${EMUSRR}_NGm.fastq_2.fastq -X 2000 -p 32 | $SAMTOOLS_DIR/samtools view -b -S - | $SAMTOOLS_DIR/samtools sort - -o $SRR_OUTPUT_DIR/${EMUSRR}_NGm_sortedbowtie2.bam
	done
fi

############################
# Begin dedup process
# This takes about an hour per SRR
for SRR_ID in $ALL_SRR_IDS
do
	echo "Beginning dedup for ${SRR_ID}"
	FILE_PREFIX="${SRR_ID}_NGm_sortedbowtie2"
	INPUT_BAM_FILE="${FILE_PREFIX}.bam"

	# 1) filter low quality reads
	# -bh to specify output as bam format w/ header
	# -q 30 is normal quality score threshold (includes multi-mapped reads)
	# -F 4 is remove unmapped reads 
	${SAMTOOLS_DIR}/samtools view -bh -q 30 -F 4 "${SRR_OUTPUT_DIR}/${INPUT_BAM_FILE}" -o "${SRR_OUTPUT_DIR}/${FILE_PREFIX}.filtered.bam"

	# 2) name sort reads so fixmate (next step) can run properly
	# -n is to sort by name
	${SAMTOOLS_DIR}/samtools sort -n -o "${SRR_OUTPUT_DIR}/${FILE_PREFIX}nsorted.bam" "${SRR_OUTPUT_DIR}/${FILE_PREFIX}.filtered.bam"

	# 3) fill in mate-pair information from filtering
	# -m adds ms tags which is used by markdup to select best reads to keep
	${SAMTOOLS_DIR}/samtools fixmate -m "${SRR_OUTPUT_DIR}/${FILE_PREFIX}nsorted.bam" "${SRR_OUTPUT_DIR}/${FILE_PREFIX}fixmate.bam"

	# 4) coordinate sort before removing pcr duplicates
	${SAMTOOLS_DIR}/samtools sort -o "${SRR_OUTPUT_DIR}/${FILE_PREFIX}sorted.bam" "${SRR_OUTPUT_DIR}/${FILE_PREFIX}fixmate.bam"

	# 5) remove pcr duplicates
	# -r is to remove
	${SAMTOOLS_DIR}/samtools markdup -r "${SRR_OUTPUT_DIR}/${FILE_PREFIX}sorted.bam" "${SRR_OUTPUT_DIR}/${FILE_PREFIX}dedup.bam"

	# 8) (skipped 6 and 7) re-sort by coordinate before indexing
	${SAMTOOLS_DIR}/samtools sort -o "${SRR_OUTPUT_DIR}/${FILE_PREFIX}sorted_dedup.bam" "${SRR_OUTPUT_DIR}/${FILE_PREFIX}dedup.bam"

	# 9) generate an index file
	${SAMTOOLS_DIR}/samtools index "${SRR_OUTPUT_DIR}/${FILE_PREFIX}sorted_dedup.bam"
done

# End dedup process
############################

# Finally, use macs3 to call peaks
# Takes about 10 minutes per SRR
QVAL="0.05"

#call peaks from the pooled repeats
macs3 callpeak -t ${SRR_OUTPUT_DIR}/SRR10059737_NGm_sortedbowtie2sorted_dedup.bam ${SRR_OUTPUT_DIR}/SRR10059738_NGm_sortedbowtie2sorted_dedup.bam ${SRR_OUTPUT_DIR}/SRR10059739_NGm_sortedbowtie2sorted_dedup.bam -f BAMPE -g 9e8 --bdg --SPMR -q ${QVAL} --keep-dup all --name "cFLhh18_altogether_q${QVAL}_macs3" --outdir ${SRR_OUTPUT_DIR}
macs3 callpeak -t ${SRR_OUTPUT_DIR}/SRR10059746_NGm_sortedbowtie2sorted_dedup.bam ${SRR_OUTPUT_DIR}/SRR10059747_NGm_sortedbowtie2sorted_dedup.bam ${SRR_OUTPUT_DIR}/SRR10059748_NGm_sortedbowtie2sorted_dedup.bam -f BAMPE -g 9e8 --bdg --SPMR -q ${QVAL} --keep-dup all --name "eFLhh18_altogether_q${QVAL}_macs3" --outdir ${SRR_OUTPUT_DIR}
macs3 callpeak -t ${SRR_OUTPUT_DIR}/SRR6713579_NGm_sortedbowtie2sorted_dedup.bam ${SRR_OUTPUT_DIR}/SRR6713585_NGm_sortedbowtie2sorted_dedup.bam ${SRR_OUTPUT_DIR}/SRR6713586_NGm_sortedbowtie2sorted_dedup.bam -f BAMPE -g 9e8 --bdg --SPMR -q ${QVAL} --keep-dup all --name "cFLhh25_altogether_q${QVAL}_macs3" --outdir ${SRR_OUTPUT_DIR}

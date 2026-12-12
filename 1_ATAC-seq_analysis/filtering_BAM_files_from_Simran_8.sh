INPUT_FOLDER="/tscc/lustre/ddn/scratch/gajindal/scratch/"
SAMTOOLS_DIR="/tscc/nfs/home/gajindal/farleylab_users_gajindal/tools/samtools-1.18"
FILE_PREFIX="Chick_HH18_FL_S10_001_NGm"
INPUT_BAM_FILE="${FILE_PREFIX}.bam"

# 1) filter low quality reads
# -bh to specify output as bam format w/ header
# -q 30 is normal quality score threshold (includes multi-mapped reads)
# -F 4 is remove unmapped reads 
${SAMTOOLS_DIR}/samtools view -bh -q 30 -F 4 "${INPUT_FOLDER}/${INPUT_BAM_FILE}" -o "${INPUT_FOLDER}/${FILE_PREFIX}.filtered.bam"

# 2) name sort reads so fixmate (next step) can run properly
# -n is to sort by name
${SAMTOOLS_DIR}/samtools sort -n -o "${INPUT_FOLDER}/${FILE_PREFIX}nsorted.bam" "${INPUT_FOLDER}/${FILE_PREFIX}.filtered.bam"

# 3) fill in mate-pair information from filtering
# -m adds ms tags which is used by markdup to select best reads to keep
${SAMTOOLS_DIR}/samtools fixmate -m "${INPUT_FOLDER}/${FILE_PREFIX}nsorted.bam" "${INPUT_FOLDER}/${FILE_PREFIX}fixmate.bam"

# 4) coordinate sort before removing pcr duplicates
${SAMTOOLS_DIR}/samtools sort -o "${INPUT_FOLDER}/${FILE_PREFIX}sorted.bam" "${INPUT_FOLDER}/${FILE_PREFIX}fixmate.bam"

# 5) remove pcr duplicates
# -r is to remove
${SAMTOOLS_DIR}/samtools markdup -r "${INPUT_FOLDER}/${FILE_PREFIX}sorted.bam" "${INPUT_FOLDER}/${FILE_PREFIX}dedup.bam"

# 8) (skipped 6 and 7) re-sort by coordinate before indexing
${SAMTOOLS_DIR}/samtools sort -o "${INPUT_FOLDER}/${FILE_PREFIX}sorted_dedup.bam" "${INPUT_FOLDER}/${FILE_PREFIX}dedup.bam"

# 9) generate an index file
${SAMTOOLS_DIR}/samtools index "${INPUT_FOLDER}/${FILE_PREFIX}sorted_dedup.bam"

#!/bin/bash

#SBATCH --account=htl175
#SBATCH --partition=hotel
#SBATCH --qos=hotel
#SBATCH --nodes=1
#SBATCH --ntasks-per-node=1
#SBATCH --cpus-per-task=1
#SBATCH --mem=10G
#SBATCH --time=10:00:00
#SBATCH --no-requeue
#SBATCH --output=slurm-%j.out-%N
#SBATCH --error=slurm-%j.err-%N
#SBATCH --mail-type END
#SBATCH --mail-user gajindal@gmail.com

source ~/.bashrc

set -euo pipefail

NGMERGE="/tscc/nfs/home/gajindal/farleylab_users_gajindal/tools/NGmerge/NGmerge"
UNMERGED_LEN=73

for R1 in *_1.fastq; do
    # Derive R2 filename
    R2="${R1/_1.fastq/_2.fastq}"

    # Skip if mate pair does not exist
    if [[ ! -f "$R2" ]]; then
        echo "⚠️  Missing pair for $R1 — skipping"
        continue
    fi

    # Sample name (SRRxxxxxxx)
    SAMPLE=$(basename "$R1" _1.fastq)

    echo "Running NGmerge on $SAMPLE"

    "$NGMERGE" -a -1 "$R1" -2 "$R2" -o "${SAMPLE}_noadapters" -u 73

    # Check exit status
    if [[ $? -eq 0 ]]; then
        echo "NGmerge completed for $SAMPLE — deleting original FASTQs"
        rm -f "$R1" "$R2"
    else
        echo "NGmerge failed for $SAMPLE — keeping FASTQs"
    fi
done

echo "All done"
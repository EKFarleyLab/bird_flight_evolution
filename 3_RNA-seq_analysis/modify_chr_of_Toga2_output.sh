#bash script to add .1 to each chromosome
awk 'BEGIN{OFS="\t"} { $1=$1".1"; print }' query_annotation-bDroNov1.hap1.gtf > query_annotation-bDroNov1.hap1-fixed.gtf
awk 'BEGIN{OFS="\t"} { $1=$1".1"; print }' query_annotation-rheAme1.gtf > query_annotation-rheAme1-fixed.gtf
awk 'BEGIN{OFS="\t"} { $1=$1".1"; print }' query_annotation-bStrCam1.hap1.gtf > query_annotation-bStrCam1.hap1-fixed.gtf

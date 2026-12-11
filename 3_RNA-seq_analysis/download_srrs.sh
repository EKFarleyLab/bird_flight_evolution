while read srr; do
  echo “downloading $srr” >> /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/fasterq_dump_stdout.txt
  /tscc/nfs/home/gajindal/farleylab_users_gajindal/tools/sratoolkit.3.0.7-centos_linux64/bin/fasterq-dump "$srr" -O /tscc/lustre/ddn/scratch/gajindal/scratch/PRJNA1338461/
done < PRJNA1338461srrs2.txt


library("DESeq2")
#emuCts <- read.delim("C:/Users/gajin/Dropbox/A__Farley Lab related things/Bioinformatics/chickens/SRR35762818-counts.txt", sep='\t', header=FALSE)
# Need to chop off first two lines
#emuCts_trimmed <- emuCts[-2,]
#emuCts_trimmed <- emuCts_trimmed[-1,]
#head(emuCts_trimmed, 2)

cts <- as.matrix(read.delim("C:/Users/gajin/Dropbox/A__Farley Lab related things/Bioinformatics/chickens/count_matrix_rhe.tsv", sep='\t',row.names="Geneid"))
coldata <- read.delim("C:/Users/gajin/Dropbox/A__Farley Lab related things/Bioinformatics/chickens/coldata_rhe.tsv", sep='\t', row.names=1)
coldata <- coldata[,c("condition","type")]
coldata$condition <- factor(coldata$condition)
coldata$type <- factor(coldata$type)
dds <- DESeqDataSetFromMatrix(countData = cts, colData = coldata, design = ~ condition)
dds <- DESeq(dds)
res <- results(dds)
write.csv(as.data.frame(res), file="C:/Users/gajin/Dropbox/A__Farley Lab related things/Bioinformatics/chickens/deseq_output_rhe.csv")
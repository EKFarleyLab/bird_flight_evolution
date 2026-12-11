library("DESeq2")


cts <- as.matrix(read.delim("C:/Users/gajin/Dropbox/A__Farley Lab related things/Bioinformatics/chickens/count_matrix_tin.tsv", sep='\t',row.names="Geneid"))
coldata <- read.delim("C:/Users/gajin/Dropbox/A__Farley Lab related things/Bioinformatics/chickens/coldata_tin.tsv", sep='\t', row.names=1)
coldata <- coldata[,c("condition","type")]
coldata$condition <- factor(coldata$condition)
coldata$type <- factor(coldata$type)
dds <- DESeqDataSetFromMatrix(countData = cts, colData = coldata, design = ~ condition)
dds <- DESeq(dds)
res <- results(dds)
write.csv(as.data.frame(res), file="C:/Users/gajin/Dropbox/A__Farley Lab related things/Bioinformatics/chickens/deseq_output_tin.csv")
# This script re-creates Valentina's Fst Manhattan plot
# November 2026
# Jeremy Summers

library(tidyverse)
library(qqman)

# load Fst data
Fst.na.arg <- read_tsv("data/slidingwindow_fst_arg_na12x_10kb.tsv")
colnames(Fst.na.arg)=c("region","chromosome","window_center","Nsites","FST")

Fst.na.arg$SNP=1:nrow(Fst.na.arg)-1
Fst.na.arg$ChrFix=as.numeric(as.factor(Fst.na.arg$chromosome))

manhattan(Fst.na.arg,
          chr="ChrFix",
          bp="window_center",
          p="FST",
          snp="SNP",
          logp=F,
          ylab="FST",
          xlab="",
          cex = 0.75)
abline(h = quantile(Fst.na.arg$FST, 0.9999), 
       col = "red", lty = 2)

## ROH

# Format data
pop_info<-read.table("pop_info.txt", header=T)

chr_lengths<-read.table("chrom_lengths.txt")
auto_length <- sum(chr_lengths$V1) / 1000

roh_lengths<-read.table("northern.hom", header=T)
length(unique(roh_lengths$IID))

roh_lengths <- roh_lengths %>%
	left_join(pop_info, by = c("IID" = "Sample_ID")) 

roh_lengths$POP = factor(roh_lengths$POP, levels=c("West_African", "Kordofan", "Nubian_Ethiopia", "Nubian_South_Sudan", "Nubian_Kenya", "Nubian_Uganda_MFNP", "Nubian_Uganda_LMNP", "Nubian_Uganda_PUWR", "Nubian_Uganda_KVNP"))

indv_info<-unique(roh_lengths$IID)

dplyr::summarise(KBAVG = mean(KB), KBSUM = sum(KB)) %>%
	mutate(percent_genome = (KBSUM/auto_length) * 100) %>%
	mutate(FROH = KBSUM/auto_length) %>%

froh<-data.frame()
for (i in 1:114){
	data<-roh_lengths[which(roh_lengths$IID==indv_info[i]),]
	froh[i,1]<-indv_info[i]
	froh[i,2]<-data$POP[1]
	froh[i,3]<-mean(data$KB)
	froh[i,4]<-sum(data$KB)
	froh[i,5]<-froh[i,4]/auto_length
	froh[i,6]<-(froh[i,5]*100)
	}
colnames(froh)<-c("ID","POP","MEAN_KB","SUM_KB","FROH","percent_genome")
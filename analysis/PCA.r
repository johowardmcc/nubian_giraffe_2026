## PCA

# All individuals
data<-read.table("gir_data.012")
data<-data[,-1]

data.pca<-prcomp(data, scale=T)
data.pca.summ<-summary(data.pca)
prop.var<-data.pca.summ$importance[2,]*100

indv<-read.table("gir_data.012.indv")
colnames(indv)="INDV"
plot.data<-cbind(indv, data.pca$x)

# Nubian giraffe only
data.nubian<-read.table("gir_nubian.012")
data.nubian<-data.nubian[,-1]

data.nubian.pca<-prcomp(data.nubian, scale=T)
data.nubian.pca.summ<-summary(data.nubian.pca)
prop.var.nubian<-data.nubian.pca.summ$importance[2,]*100

indv.nubian<-read.table("gir_nubian.012.indv")
colnames(indv.nubian)="INDV"
plot.data.nubian<-cbind(indv.nubian, data.nubian.pca$x)

# Make plots
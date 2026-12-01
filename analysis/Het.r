## Heterozygosity

# Import data
het<-read.table("gir_data.het", header=T)

het$HET<-het$N_SITES-het$O.HOM.
het$PROP<-het$HET/2314214705

# Make plot
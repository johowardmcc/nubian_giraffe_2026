for i in {1..14}; do

	sed -n $i"p" chr_accession.txt > temp$PBS_ARRAYID
	CHROM=$(awk '{print $1}' temp$PBS_ARRAYID)
	rm temp$PBS_ARRAYID

	echo Starting $CHROM
	
	gatk --java-options "-Xmx40G -XX:ConcGCThreads=1 -XX:ParallelGCThreads=1" GenomicsDBImport \
		--sample-name-map samples.map \
		--genomicsdb-workspace-path $i \
		-L $CHROM \
		--tmp-dir TEMP \
		--genomicsdb-shared-posixfs-optimizations true \
		--bypass-feature-reader true \
		--batch-size 40 &

done

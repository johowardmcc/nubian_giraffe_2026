#!/bin/bash

# Run Parabricks 4.0 haplotypecaller

export bam=/2.ALIGN
export out=/3.GENOTYPE/GVCF
export ref=GCA_013496395.1_ASM1349639v1_genomic.fna

cd $out

now=$(date +%F%t"%T")
echo Starting haplotypecaller $now

for i in {1..50}
do

	sed -n $i"p" sample_list.txt > temp$i
	SAMPLE=$(awk '{print $1}' temp$i)
	rm temp$i
	
	echo Starting $SAMPLE
	
	docker run \
		--gpus all \
		--rm \
		--volume $bam:/workdir \
		--volume $out:/outputdir \
	nvcr.io/nvidia/clara/clara-parabricks:4.0.0-1 \
 	pbrun haplotypecaller \
		--ref /workdir/$ref \
		--in-bam /workdir/${SAMPLE}.bam \
		--gvcf \
		--out-variants /outputdir/${SAMPLE}.g.vcf

	echo Finished $SAMPLE
done

now=$(date +%F%t"%T")
echo finished haplotypecaller $now

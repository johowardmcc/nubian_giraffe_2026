#!/bin/bash

# Sept 2024
# Run Parabricks 4.0 fq2bam 
export out=/2.ALIGN
export trim=/1.QC/trim_out
export ref=GCA_013496395.1_ASM1349639v1_genomic.fna
export stats=/2.ALIGN/stats

cd $out

now=$(date +%F%t"%T")
echo Starting fq2bam $now

for i in {1..30}
do
	sed -n $i"p" sample_list.txt > temp$i
	SAMPLE=$(awk '{print $1}' temp$i)
	rm temp$i
	
	echo Starting $SAMPLE

	docker run \
		--gpus all \
		--rm \
		--volume $trim:/workdir \
		--volume $out:/outputdir \
	nvcr.io/nvidia/clara/clara-parabricks:4.0.0-1 \
	pbrun fq2bam \
		--ref /workdir/$ref \
		--in-fq /workdir/${SAMPLE}_trimmed_1P.fq.gz /workdir/${SAMPLE}_trimmed_2P.fq.gz \
		--out-bam /outputdir/$SAMPLE.bam \
		--out-duplicate-metrics /outputdir/log/$SAMPLE.markdups \
		--logfile /outputdir/log/$SAMPLE.log \
		--tmp-dir /outputdir/temp

done

now=$(date +%F%t"%T")
echo finished fq2bam $now
echo Getting alignment stats $now

source /usr/local/bin/miniconda3/etc/profile.d/conda.sh
conda activate bamstats

for i in {1..30}
do	
	sed -n $i"p" sample_list.txt > temp$i
	SAMPLE=$(awk '{print $1}' temp$i)
	rm temp$i

	echo Starting $SAMPLE
	mkdir $stats/$SAMPLE

	samtools flagstat $out/$SAMPLE.bam > $stats/$SAMPLE/$SAMPLE.flagstat
	
	echo flagstats done

	unset DISPLAY
	qualimap bamqc --java-mem-size=32G -nt 8 -bam $out/$SAMPLE.bam -c -outdir $stats/$SAMPLE
	
	echo qualimap done

done

now=$(date +%F%t"%T")
echo Finished getting alignment stats $now
echo mapreads completed $now

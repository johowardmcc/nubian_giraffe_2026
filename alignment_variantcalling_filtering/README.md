# The importance of genetic monitoring for conservation translocations: restoring Nubian giraffe in Uganda: alignment, variant calling and filtering

## 1. Quality control
### FastQC and trim
FastQC (concatenated) raw data and generate MultitQC report, trim poor quality data, FastQC trimmed data and generate MultiQC report for trimmed data\
Requires:
* 1.1_qc/snakefile
* 1.1_qc/config.yml - list of sample IDs
* 1.1_qc/adaptor_file.fa - adaptor sequences in fasta format
* 1.1_qc/envs/wgs_qc.yml

## 2. Alignment
### Map reads
Map reads to reference sequence with bwa (NVIDIA Parabricks)\
Requires:
* 2.1_mapreads.sh
* Sample list, one ID per line
* BWA indexed reference genome in the same directory as trimmed reads

### Downsample high coverage reference samples
Downsample to 10x any reference sample with coverage more than 3 sds away from the mean\
Re-run alignment QC (samtools flagstat and qualimap)\
Requires:
* 2.2_downsample/Snakefile
* 2.2_downsample/sample_list_downsample.txt - tab separated list of sample IDs and downsampling proportion, one sample per line
* 2.2_downsample/envs/downsample_bam.yml

## 3. Genotyping
### HaplotypeCaller
Create variants file (GVCF) per sample with GATK HaplotypeCaller (NVIDIA Parabricks)\
Requires:
* 3.1_haplotypecaller.sh
* Sample list, one ID per line
* Reference genome in the same directory as alignments

### GenomicsDB Import
Import per-sample GVCFs into genomics database for genotyping\
Requires:
* 3.2_genomicsdbimport.sh
* samples.map - tab separated list of sample ID and path to corresponding GVCF

### GenotypeGVCFs/SelectVariants
Perform joint-genotyping, select variants and apply GATK reccomended hard filters\
Requires:
* 3.3_genotypegvcf/snakefile
* 3.3_genotypegvcf/envs/genotype.yml

## 4. Filtering
Filter variants ready for analysis\
Requires:
* 4.1_filter/snakefile
* 4.1_filter/concat_file_list.txt
* 4.1_filter/rename_samples.txt
* 4.1_filter/rename_chrs.txt
* 4.1_filter/envs/genotype.yml

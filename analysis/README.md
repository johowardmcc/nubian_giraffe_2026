# The importance of genetic monitoring for conservation translocations: restoring Nubian giraffe in Uganda: analysis

## 1. Population structure
### More stringent filtering
Filter data to (1) remove related individuals (2) filter SNPs to impose a MAC >= 2 and\
(3) thin SNPs at random to 1 SNP / 20Kb

### PCA
PCA in R using prcomp\
Requires:
* 012 file (generated using vcftools --012)

### ADMIXTURE
Analyses of population structure using ADMIXTURE\
Requires:
* bed file (generated using plink --make-bed)
* run_admixture.sh

### Pairwise Fst
Computed for each pair of populations using vcftools --weir-fst-pop
 
## 3. Genetic diversity
### Heterozygostiy
Estimate heterozygous sites per individual\
Requires:
* het file (generated using vcftools --het)

### ROH
Identify ROH per individual\
Requires:
* hom file (generated using plink --)

## 4. Effective population size
Estimate recent effective population size\
Requires:
* hom file (generated using plink --)

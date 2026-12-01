#!/bin/bash

export BED=gir_nubian.bed

for i in {2..10}
do
	
	echo Starting K=$i
	admixture $BED $i --cv
	
done

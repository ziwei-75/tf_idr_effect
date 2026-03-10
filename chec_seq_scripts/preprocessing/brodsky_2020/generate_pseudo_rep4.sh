#!/bin/bash

bam_dir=../../../data/chec_seq_data/raw/brodsky_2020
input_bam=${bam_dir}/Msn2_nonDBD_60s.bam
basename=$(basename ${input_bam} .bam)
output_dir=${bam_dir}/pseudoreplicates/
echo $basename

# # Split BAM into pseudoreplicates (keeping read pairs together)
samtools view -h ${input_bam} | \
awk -v outdir="${output_dir}" -v base="${basename}" 'BEGIN{srand(42)} 
    /^@/ {print > outdir "/head.tmp"; next}
    {
        id=$1
        if (!(id in seen)) {
            r = rand(); seen[id] = r
        }
        if (seen[id] < 0.5)
            print > outdir "/" base "_pseudo1.sam"
        else
            print > outdir "/" base "_pseudo2.sam"
    }'

# Add headers and convert to BAM
cat ${output_dir}/head.tmp ${output_dir}/${basename}_pseudo1.sam | samtools view -bS - > ${output_dir}/${basename}_pseudo1.bam
cat ${output_dir}/head.tmp ${output_dir}/${basename}_pseudo2.sam | samtools view -bS - > ${output_dir}/${basename}_pseudo2.bam

samtools sort -o ${output_dir}/${basename}_pseudo1.sorted.bam ${output_dir}/${basename}_pseudo1.bam
samtools sort -o ${output_dir}/${basename}_pseudo2.sorted.bam ${output_dir}/${basename}_pseudo2.bam
samtools index ${output_dir}/${basename}_pseudo1.sorted.bam
samtools index ${output_dir}/${basename}_pseudo2.sorted.bam

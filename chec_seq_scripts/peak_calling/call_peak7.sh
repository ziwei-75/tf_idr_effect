#!/bin/bash
#SBATCH --time=24:00:00
#SBATCH --ntasks=1
#SBATCH --mem=64GB
#SBATCH --partition=akundaje,normal

bam_dir=../../data/chec_seq_data/raw/brodsky_2020/
peak_output_dir=../../data/chec_seq_data/processed/peaks/brodsky_2020/
macs3 callpeak -t $bam_dir/Msn2_nonDBD_60s.bam \
    --nomodel \
    --shift 0 \
    --extsize 20 \
    --call-summits \
    --keep-dup all \
    --outdir $peak_output_dir \
    --gsize 12400000 \
    -n Msn2_nonDBD_60s_chec_tf_peaks 


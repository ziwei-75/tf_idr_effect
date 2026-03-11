#!/bin/bash
#SBATCH --time=24:00:00
#SBATCH --ntasks=1
#SBATCH --mem=64GB
#SBATCH --partition=akundaje,normal

bam_dir=../../data/chec_seq_data/raw/mahendrawada_et_al_2025/
peak_output_dir=../../data/chec_seq_data/processed/peaks/mahendrawada_et_al_2025/
macs3 callpeak -t $bam_dir/msn2-30C_1_pe.bam $bam_dir/msn2-30C_2_pe.bam $bam_dir/msn2-30C_3_pe.bam \
    -c $bam_dir/freeMNase_1_pe.bam $bam_dir/freeMNase_2_pe.bam \
    --nomodel \
    --shift 0 \
    --extsize 20 \
    --call-summits \
    --keep-dup all \
    --outdir $peak_output_dir \
    --gsize 12400000 \
    -n msn2-30C_chec_tf_peaks 


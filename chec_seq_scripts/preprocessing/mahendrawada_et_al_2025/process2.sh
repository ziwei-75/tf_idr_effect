bam_dir=../../../data/chec_seq_data/raw/mahendrawada_et_al_2025/
samtools merge -f $bam_dir/msn2-37C_merged.bam $bam_dir/msn2-37C_1_pe.bam $bam_dir/msn2-37C_2_pe.bam $bam_dir/msn2-37C_3_pe.bam
samtools sort $bam_dir/msn2-37C_merged.bam > $bam_dir/msn2-37C_merged.sorted.bam
samtools index $bam_dir/msn2-37C_merged.sorted.bam
#samtools merge -f $bam_dir/freeMNase_merged.bam $bam_dir/freeMNase_1_pe.bam $bam_dir/freeMNase_2_pe.bam
#samtools sort $bam_dir/freeMNase_merged.bam > $bam_dir/freeMNase_merged_sorted.bam
#samtools index $bam_dir/freeMNase_merged_sorted.bam 

## get coverage of 5’ positions of the plus strand
chrom_sizes=../../../data/ref_data/saccer3/sacCer3.chrom.sizes
samtools view -b $bam_dir/msn2-37C_merged.sorted.bam $(cut -f 1 $chrom_sizes) | \
	bedtools genomecov -5 -bg -strand + -ibam stdin | \
	sort -k1,1 -k2,2n > $bam_dir/msn2-37C_merged.plus.bedGraph

# get coverage of 5’ positions of the minus strand
samtools view -b $bam_dir/msn2-37C_merged.sorted.bam $(cut -f 1 $chrom_sizes) | \
        bedtools genomecov -5 -bg -strand - -ibam stdin | \
        sort -k1,1 -k2,2n > $bam_dir/msn2-37C_merged.minus.bedGraph

# Convert bedGraph files to bigWig files
bedGraphToBigWig $bam_dir/msn2-37C_merged.plus.bedGraph $chrom_sizes $bam_dir/msn2-37C_merged.plus.bw
bedGraphToBigWig $bam_dir/msn2-37C_merged.minus.bedGraph $chrom_sizes $bam_dir/msn2-37C_merged.minus.bw

# get coverage of 5’ positions of the control plus strand
#samtools view -b $bam_dir/freeMNase_merged_sorted.bam  $(cut -f 1 $chrom_sizes) | \
#        bedtools genomecov -5 -bg -strand + -ibam stdin | \
#        sort -k1,1 -k2,2n > $bam_dir/control_plus.bedGraph
#
## get coverage of 5' positions of the control minus strand
#samtools view -b $bam_dir/freeMNase_merged_sorted.bam  $(cut -f 1 $chrom_sizes) | \
#        bedtools genomecov -5 -bg -strand - -ibam stdin | \
#        sort -k1,1 -k2,2n > $bam_dir/control_minus.bedGraph
#
## Convert bedGraph files to bigWig files
#bedGraphToBigWig $bam_dir/control_plus.bedGraph $chrom_sizes $bam_dir/control_plus.bw
#bedGraphToBigWig $bam_dir/control_minus.bedGraph $chrom_sizes $bam_dir/control_minus.bw

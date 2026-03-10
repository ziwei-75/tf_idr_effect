bam_dir=../../../data/chec_seq_data/raw/brodsky_2020/
# samtools merge -f $bam_dir/Msn2_merged.bam $bam_dir/Msn2_1.bam $bam_dir/Msn2_2.bam
samtools sort $bam_dir/Msn2_nonDBD_90s.bam > $bam_dir/Msn2_nonDBD_90s.sorted.bam
samtools index $bam_dir/Msn2_nonDBD_90s.sorted.bam


## get coverage of 5’ positions of the plus strand
chrom_sizes=../../../data/ref_data/saccer3/sacCer3.chrom.sizes
samtools view -b $bam_dir/Msn2_nonDBD_90s.sorted.bam $(cut -f 1 $chrom_sizes) | \
	bedtools genomecov -5 -bg -strand + -ibam stdin | \
	sort -k1,1 -k2,2n > $bam_dir/Msn2_nonDBD_90s.plus.bedGraph

# get coverage of 5’ positions of the minus strand
samtools view -b $bam_dir/Msn2_nonDBD_90s.sorted.bam $(cut -f 1 $chrom_sizes) | \
       bedtools genomecov -5 -bg -strand - -ibam stdin | \
       sort -k1,1 -k2,2n > $bam_dir/Msn2_nonDBD_90s.minus.bedGraph

# Convert bedGraph files to bigWig files
bedGraphToBigWig $bam_dir/Msn2_nonDBD_90s.plus.bedGraph $chrom_sizes $bam_dir/Msn2_nonDBD_90s.plus.bw
bedGraphToBigWig $bam_dir/Msn2_nonDBD_90s.minus.bedGraph $chrom_sizes $bam_dir/Msn2_nonDBD_90s.minus.bw


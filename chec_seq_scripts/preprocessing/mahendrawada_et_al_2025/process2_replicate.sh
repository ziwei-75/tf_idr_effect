bam_dir=../../../data/chec_seq_data/raw/mahendrawada_et_al_2025/
chrom_sizes=../../../data/ref_data/saccer3/sacCer3.chrom.sizes

for i in 1 2 3; do
  echo "Processing replicate $i..."

  bam="$bam_dir/msn2-37C_${i}_pe.bam"
  sorted="$bam_dir/msn2-37C_${i}_pe_sorted.bam"

  # Sort and index BAM file
  samtools sort -o $sorted $bam
  samtools index $sorted

  # Loop through strands
  for strand in plus minus; do
    if [ $strand == "plus" ]; then
      strand_flag="+"
    fi

    if [ $strand == "minus" ]; then
      strand_flag="-"
    fi

    echo "Generating bedGraph for ${strand} strand of replicate ${i}..."

    bedtools genomecov -5 -bg -strand $strand_flag -ibam $sorted -g $chrom_sizes | \
      sort -k1,1 -k2,2n > $bam_dir/msn2-37C_${i}.${strand}.bedGraph

    echo "Converting bedGraph to BigWig for ${strand} strand of replicate ${i}..."

    bedGraphToBigWig $bam_dir/msn2-37C_${i}.${strand}.bedGraph \
                     $chrom_sizes \
                     $bam_dir/msn2-37C_${i}.${strand}.bw
  done

  echo "Finished replicate $i."
done
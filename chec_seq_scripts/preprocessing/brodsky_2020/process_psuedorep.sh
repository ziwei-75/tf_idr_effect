bam_dir=../../../data/chec_seq_data/raw/brodsky_2020/pseudoreplicates
chrom_sizes=../../../data/ref_data/saccer3/sacCer3.chrom.sizes

for name in Msn2_60s Msn2_DBD_60s Msn2_DBD_90s Msn2_nonDBD_60s Msn2_nonDBD_90s; do
  echo "Processing sample: $name"
    for i in 1 2; do
      echo "Processing replicate $i..."

      sorted="$bam_dir/${name}_pseudo${i}.sorted.bam"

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
          sort -k1,1 -k2,2n > $bam_dir/${name}_pseudo${i}.${strand}.bedGraph

        echo "Converting bedGraph to BigWig for ${strand} strand of replicate ${i}..."

        bedGraphToBigWig $bam_dir/${name}_pseudo${i}.${strand}.bedGraph \
                        $chrom_sizes \
                        $bam_dir/${name}_pseudo${i}.${strand}.bw
      done

      echo "Finished replicate $i."
    done
done
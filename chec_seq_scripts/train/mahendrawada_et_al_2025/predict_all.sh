REFERENCE_DIR=../../../data/ref_data/saccer3/
BASE_DIR=../../../chec_seq_scripts/train/mahendrawada_et_al_2025/train_v2
MODEL_DIR=../../../chec_seq_models_v2/mahendrawada_et_al_2025/msn2_37C_2/
CHROM_SIZES=$REFERENCE_DIR/sacCer3.chrom.sizes
REFERENCE_GENOME=$REFERENCE_DIR/sacCer3.fa
INPUT_DATA=$BASE_DIR/msn2-37C.json
mkdir -p $MODEL_DIR/predictions_and_metrics_split000_all 
bpnet-predict \
        --model $MODEL_DIR/model_split000 \
        --chrom-sizes $CHROM_SIZES \
        --chroms $(paste -s -d ' ' ../../../data/ref_data/saccer3/chroms.txt) \
        --reference-genome $REFERENCE_GENOME \
        --output-dir $MODEL_DIR/predictions_and_metrics_split000_all \
        --input-data $INPUT_DATA \
        --sequence-generator-name BPNet \
        --input-seq-len 596 \
        --output-len 250 \
        --output-window-size 250 \
        --batch-size 64 \
        --reverse-complement-average \
        --threads 1 \
        --generate-predicted-profile-bigWigs


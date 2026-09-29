# TF-IDR Effect

## Overview
The `tf_idr_effect` project investigates the impact of intrinsically disordered regions (IDRs) on transcription factor (TF) binding to DNA. To analyze and evaluate these effects, this repository contains scripts and notebooks for training two types of models:
* **AffinityNet:** Trained on BET-seq measured TF-DNA binding energies across both promoter and degenerate libraries.
* **BPNet:** Trained on ChEC-seq data.

## Installation & Environment
This project utilizes the same conda environment as ReporterNet. To set up your system, follow **Option A: Training & Interpretation Environment** in the [ReporterNet installation instructions](https://github.com/kundajelab/reporterNet/blob/main/README.md).

## Usage & Repository Structure

### AffinityNet Models (BET-seq)
The Jupyter notebooks for training the AffinityNet models are located in the `notebooks/` directory:
* **Promoter Library:** [`notebooks/train_promoter_lib.ipynb`](notebooks/train_promoter_lib.ipynb)
* **Degenerate Library:** [`notebooks/train_degen_library.ipynb`](notebooks/train_degen_library.ipynb)

### BPNet Models (ChEC-seq)
The BPNet models are trained utilizing the [`bpnet-refactor`](https://github.com/kundajelab/bpnet-refactor) framework. 
* **Training Script:** Located at `chec_seq_scripts/train`

## License
This project is licensed under the MIT License. See the `LICENSE` file for details.

## Contact
For questions or feedback, please contact the project maintainer at ziwei75@stanford.edu.

## How to Cite
A preprint for this project will be available soon. In the meantime, if you use AffinityNet or this codebase in your work, please link to this repository. Check back shortly for the formal citation!

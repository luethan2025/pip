#!/bin/sh

conda init
conda activate base

python3 -m pip install --upgrade pip

pip3 install datasets
pip3 install torch torchvision --index-url https://download.pytorch.org/whl/cu128
pip3 install torchcodec

pip3 install nerfstudio
pip3 install huggingface_hub
pip3 install yt-dlp[default]

conda install -y -n base -c conda-forge \
    colmap \
    ffmpeg

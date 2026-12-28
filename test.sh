#!/bin/bash

python - <<'PY'
import torch

print("********** PyTorch **********")
print(f"PyTorch version:       {torch.__version__}")
print(f"CUDA version:          {torch.version.cuda}")
print(f"CUDA available:        {torch.cuda.is_available()}")

if torch.cuda.is_available():
    print(f"GPU:                   {torch.cuda.get_device_name(0)}")
    print(f"BF16 supported:        {torch.cuda.is_bf16_supported()}")
    print(f"GPU capability:        {torch.cuda.get_device_capability(0)}")
else:
    print("GPU:                   Not available")
    print("BF16 supported:        No CUDA GPU available")

print("******************************************")
PY

echo ""
echo "********** NVIDIA Driver **********"
nvidia-smi

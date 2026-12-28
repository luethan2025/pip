#!/bin/bash

# +-----------------------------------------------------------------------------------------+
# | CUDA                                                                                    |
# +-----------------------------------------------------------------------------------------+

echo "+-----------------------------------------------------------------------------------------+"
echo "| CUDA                                                                                    |"
echo "+-----------------------------------------------------------------------------------------+"

export CUDA_HOME=$CONDA_PREFIX
export CPATH=$CONDA_PREFIX/targets/x86_64-linux/include${CPATH:+:$CPATH}
export LIBRARY_PATH=$CONDA_PREFIX/targets/x86_64-linux/lib:$CONDA_PREFIX/lib${LIBRARY_PATH:+:$LIBRARY_PATH}
export TORCH_CUDA_ARCH_LIST=12.0
export MAX_JOBS=1

echo "CUDA_HOME:            $CUDA_HOME"
echo "TORCH_CUDA_ARCH_LIST: $TORCH_CUDA_ARCH_LIST"
echo "MAX_JOBS:             $MAX_JOBS"

echo "+-----------------------------------------------------------------------------------------+"
echo ""

# +-----------------------------------------------------------------------------------------+
# | PyTorch                                                                                 |
# +-----------------------------------------------------------------------------------------+

python - <<'PY'
import torch

print("+-----------------------------------------------------------------------------------------+")
print("| PyTorch                                                                                 |")
print("+-----------------------------------------------------------------------------------------+")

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

print("+-----------------------------------------------------------------------------------------+")
PY

echo ""

# +-----------------------------------------------------------------------------------------+
# | gsplat                                                                                  |
# +-----------------------------------------------------------------------------------------+

echo "+-----------------------------------------------------------------------------------------+"
echo "| gsplat                                                                                  |"
echo "+-----------------------------------------------------------------------------------------+"

if python -m pip show gsplat > /dev/null 2>&1; then
    echo "gsplat installed"
    python -c "from gsplat.cuda._backend import _C; print('gsplat OK')"
else
    echo "gsplat NOT installed"
fi

echo "+-----------------------------------------------------------------------------------------+"
echo ""

# +-----------------------------------------------------------------------------------------+
# | NVIDIA Driver                                                                           |
# +-----------------------------------------------------------------------------------------+

nvidia-smi

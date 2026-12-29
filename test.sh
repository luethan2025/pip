#!/bin/bash

# +-----------------------------------------------------------------------------------------+
# | CUDA                                                                                    |
# +-----------------------------------------------------------------------------------------+

echo "+-----------------------------------------------------------------------------------------+"
echo "| CUDA                                                                                    |"
echo "+--------------------------------+--------------------------------------------------------+"

export CUDA_HOME=$CONDA_PREFIX
export CPATH=$CONDA_PREFIX/targets/x86_64-linux/include${CPATH:+:$CPATH}
export LIBRARY_PATH=$CONDA_PREFIX/targets/x86_64-linux/lib:$CONDA_PREFIX/lib${LIBRARY_PATH:+:$LIBRARY_PATH}
export TORCH_CUDA_ARCH_LIST=12.0
export MAX_JOBS=1

printf "| %-30s | %-54.54s |\n" "CUDA_HOME" "$CUDA_HOME"
printf "| %-30s | %-54.54s |\n" "CUDA Architecture" "$TORCH_CUDA_ARCH_LIST"
printf "| %-30s | %-54.54s |\n" "MAX_JOBS" "$MAX_JOBS"

echo "+--------------------------------+--------------------------------------------------------+"
echo ""

# +-----------------------------------------------------------------------------------------+
# | PyTorch                                                                                 |
# +-----------------------------------------------------------------------------------------+

python - <<'PY'
import torch

W = 89

def row(label, value):
    print(f"| {label:<30} | {str(value):<54.54} |")

print("+-----------------------------------------------------------------------------------------+")
print(f"| {'PyTorch':<88}|")
print("+--------------------------------+--------------------------------------------------------+")

row("PyTorch Version", torch.__version__)
row("CUDA Version", torch.version.cuda)
row("CUDA Available", torch.cuda.is_available())

if torch.cuda.is_available():
    row("GPU", torch.cuda.get_device_name(0))
    row("BF16 Supported", torch.cuda.is_bf16_supported())
    row("GPU Capability", torch.cuda.get_device_capability(0))
else:
    row("GPU", "Not Available")
    row("BF16 Supported", "No CUDA GPU available")

print("+--------------------------------+--------------------------------------------------------+")
PY

echo ""

# +-----------------------------------------------------------------------------------------+
# | gsplat                                                                                  |
# +-----------------------------------------------------------------------------------------+

echo "+-----------------------------------------------------------------------------------------+"
echo "| gsplat                                                                                  |"
echo "+--------------------------------+--------------------------------------------------------+"

if python -m pip show gsplat > /dev/null 2>&1; then
    GSPLAT_VERSION=$(python -m pip show gsplat | grep '^Version:' | awk '{print $2}')

    printf "| %-30s | %-54s |\n" "Installed" "Yes"
    printf "| %-30s | %-54s |\n" "Version" "$GSPLAT_VERSION"

    python -c "from gsplat.cuda._backend import _C"
else
    printf "| %-30s | %-54s |\n" "Installed" "No"
fi

echo "+--------------------------------+--------------------------------------------------------+"
echo ""

# +-----------------------------------------------------------------------------------------+
# | NVIDIA Driver                                                                           |
# +-----------------------------------------------------------------------------------------+

nvidia-smi

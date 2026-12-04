#!/bin/bash
# 用法：切换到 T4 GPU 后运行 bash scripts/start_comfyui.sh

cd /workspace/ComfyUI || exit 1
python main.py --listen 0.0.0.0 --port 8188 --enable-cors-header

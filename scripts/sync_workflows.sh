#!/bin/bash
# 用法：在仓库根目录运行 bash scripts/sync_workflows.sh

COMFY_DIR="/workspace/ComfyUI"
WORKFLOW_TARGET="$COMFY_DIR/user/default/workflows/my_noobai"

mkdir -p "$COMFY_DIR/user/default/workflows"
rm -rf "$WORKFLOW_TARGET"
ln -s "$(pwd)/workflows" "$WORKFLOW_TARGET"

echo "Synced workflows to: $WORKFLOW_TARGET"

# comfyui-noobai-4k1

基于 **NoobAI-XL (Epsilon-pred)** + **AnimeFix (Face/Hand/Clothes Detailer)** + **SeedVR2 7B** 的二次元出图与 4K 超分工作流仓库（适配 16GB T4）。

## 工作流清单 (`workflows/`)
1. `01_animefix_facefix_v2.json`：来自开源项目 [ExMikuPro/AnimeFix-Workflow](https://github.com/ExMikuPro/AnimeFix-Workflow)（文本生图 → 基础放大 → 精修 → 手部/面部/眼部细节修复）。
2. `02_animefix_v3_clothes_repair.json`：来自 [ExMikuPro/AnimeFix-Workflow](https://github.com/ExMikuPro/AnimeFix-Workflow) v3 版本（在脸部与手部修复基础上增加服饰细节修复）。
3. `03_seedvr2_4k_image_upscale.json`：来自 [numz/ComfyUI-SeedVR2_VideoUpscaler](https://github.com/numz/ComfyUI-SeedVR2_VideoUpscaler)（SeedVR2 7B 纯像素 4K 超分，锁死原画风笔触）。

> 在 ComfyUI 中加载 `01` / `02` 后，只需将底模节点切换为你的 `NoobAI-XL (Epsilon-pred)` 并接上 `Load LoRA` 节点即可。

## 必备模型与存放路径
- **主力底模**：`NoobAI-XL (Epsilon-pred / 主流融合版)` -> `ComfyUI/models/checkpoints/`
- **画风/角色 LoRA**：`*.safetensors` -> `ComfyUI/models/loras/`
- **修脸检测模型**：`face_yolov8m.pt` 等 -> `ComfyUI/models/ultralytics/bbox/`
- **4K 超分模型**：`SeedVR2 7B` -> 按 `ComfyUI-SeedVR2_VideoUpscaler` 插件说明存放

## 必备插件 (`custom_nodes`)
- `ComfyUI-Manager`（插件与缺失节点一键安装）
- `ComfyUI-Impact-Pack`（FaceDetailer / HandDetailer 核心依赖）
- `rgthree-comfy`（Power Lora Loader 多 LoRA 开关）
- `ComfyUI-SeedVR2_VideoUpscaler`（SeedVR2 7B 超分节点）

## NoobAI-XL (EPS) 常用推荐参数
- **分辨率**：`832x1216`（竖版） / `1216x832`（横版） / `1024x1024`（方图）
- **采样器 (Sampler)**：`Euler a`
- **调度器 (Scheduler)**：`Normal` 或 `SGM Uniform`
- **步数 (Steps)**：`24 ~ 28`
- **CFG**：`5.0 ~ 7.0`

## Cloud Studio 一键同步
```bash
bash scripts/sync_workflows.sh
```

#!/bin/bash

# This file will be sourced in init.sh




# https://github.com/MushroomFleet/Runpod-init
COMFYUI_DIR=${WORKSPACE}/ComfyUI
workflows_dir=${WORKSPACE}/ComfyUI/user/default/workflows

mkdir -p "${WORKSPACE}/ComfyUI/user/default/workflows"
mkdir -p "${WORKSPACE}/ComfyUI/Inputs/Downloaded/Parked"
mkdir -p "${WORKSPACE}/ComfyUI/Inputs/Next/Best"
mkdir -p "${WORKSPACE}/ComfyUI/Inputs/Next/Park"
mkdir -p "${WORKSPACE}/ComfyUI/Inputs/Processed"

mkdir -p "${WORKSPACE}/environments/python/comfyui"
cd "${WORKSPACE}/environments/python/"

# Check and install python3.12 python3.12-venv
# Check if python3.12 and python3.12-venv are installed
if ! dpkg -l | grep -qw python3.12 || ! dpkg -l | grep -qw python3.12-venv; then
    echo "python3.12 or python3.12-venv is not installed. Installing now..."
    sudo apt update && sudo apt install -y python3.12 python3.12-venv
else
    echo "python3.12 and python3.12-venv are already installed."
fi


/usr/bin/python3.12 -m venv comfyui

#/usr/bin/python3 -m venv serviceportal
#/usr/bin/python3 -m venv api
COMFYUI_VENV_DIR=${WORKSPACE}environments/python/comfyui
mkdir -p "${COMFYUI_VENV_DIR}"
source "${COMFYUI_VENV_DIR}/bin/activate"

# Packages are installed after nodes so we can fix them...

DEFAULT_WORKFLOW="https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/workflows/flux-comfyui-example.json"
  DEFAULT_WORKFLOW="https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/workflows/Workflow_API.json"
CRON_SCRIPT="https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/submit_prompt.sh"

mkdir -p "${WORKSPACE}/storage/stable_diffusion/models/ultralytics/segm"
mkdir -p "${WORKSPACE}/storage/stable_diffusion/models/ultralytics/bbox"
mkdir -p "${WORKSPACE}/storage/stable_diffusion/models/sams"

APT_PACKAGES=(
    "netcat"
    "libmagickwand-dev"
    "axel"
    "screen"
    "tree"
    "ncdu"
    "socat"
    "cron"
    "libgl1"
    "libegl1"
    "libgles2"
    "libglib2.0-0"
    "libsm6"
    "libxext6"
    "libxrender1"
    "ffmpeg"
)

#apt-get update --fix-missing &&  apt install -y   libmagickwand-dev axel tree screen socat  cron   libgl1 libegl1 libgles2 libglib2.0-0 libsm6 libxext6 libxrender1 ffmpeg


PIP_PACKAGES=(
    "resynthesizer=1.2"
    "OpenEXR=3.4.4"
    "soundfile=0.13.1"
    "uvicorn==0.30.6"
    "fastapi==0.115.0"
    "torchsde==0.2.6"
)

CHECKPOINT_MODELS=(
  #
  #  "https://civitai.com/api/download/models/813603?type=Model&format=SafeTensor&size=full&fp=fp16&token=${CIVITAI_TOKEN}"
#  "https://civitai.com/api/download/models/2951793?fileId=2831566&token=${CIVITAI_TOKEN}"
#    "https://civitai.com/api/download/models/143906?fileId=106430&token=${CIVITAI_TOKEN}"
)

# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui-advanced-vision
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/websocket_image_save.py
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui-fashn-human-parser
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/ComfyUI-Optical-Realism
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui_simpler
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui-filepathcreator
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui-post-processing-nodes
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/cg-use-everywhere
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/ComfyUI-Flux2Klein-Enhancer
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui-custom-scripts
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui-detail-daemon
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui-quadmoons-nodes
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/controlaltai-nodes
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui-jdcn
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui_ultimatesdupscale
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/ComfyUI_essentials
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/rgthree-comfy
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/virtuoso-nodes
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui_controlnet_aux
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/efficiency-nodes-comfyui
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/comfyui-kjnodes
# [INFO]    0.0 seconds: /opt/ComfyUI/custom_nodes/Vantage-Nodes
# [INFO]    0.1 seconds: /opt/ComfyUI/custom_nodes/ComfyUI-Manager
# [INFO]    0.1 seconds: /opt/ComfyUI/custom_nodes/comfyui-impact-pack
# [INFO]    0.1 seconds: /opt/ComfyUI/custom_nodes/a-person-mask-generator
# [INFO]    0.1 seconds: /opt/ComfyUI/custom_nodes/comfyui-propost
# [INFO]    0.1 seconds: /opt/ComfyUI/custom_nodes/comfyui-easy-use
# [INFO]    0.3 seconds: /opt/ComfyUI/custom_nodes/comfyui-qwenvl
# [INFO]    0.3 seconds: /opt/ComfyUI/custom_nodes/res4lyf
# [INFO]    0.4 seconds: /opt/ComfyUI/custom_nodes/comfyui-levelpixel
# [INFO]    1.1 seconds: /opt/ComfyUI/custom_nodes/was-ns
# [INFO]    2.1 seconds: /opt/ComfyUI/custom_nodes/comfyui_layerstyle


NODES=(
    "https://github.com/sk-palani/ComfyUI_Simpler"
#    "https://github.com/1038lab/ComfyUI-QwenVL"
    "https://github.com/Deaquay/ComfyUI-Qwen3.5-Uncensored"
    "https://github.com/ClownsharkBatwing/RES4LYF"
    "https://github.com/ostris/ComfyUI-Advanced-Vision"
    "https://github.com/Jonseed/ComfyUI-Detail-Daemon"
    "https://github.com/dsrunpod/comfyui-fashn-human-parser"
    "https://github.com/pythongosssss/ComfyUI-Custom-Scripts"
    "https://github.com/rgthree/rgthree-comfy"
    "https://github.com/chflame163/ComfyUI_LayerStyle"
    "https://github.com/chrisgoringe/cg-use-everywhere"
    "https://github.com/EllangoK/ComfyUI-post-processing-nodes"
    "https://github.com/HECer/ComfyUI-FilePathCreator"
    "https://github.com/Tenney95/ComfyUI-NodeAligner"
#    "https://github.com/Fannovel16/ComfyUI-MagickWand"
   "https://github.com/Fannovel16/comfyui_controlnet_aux"
#    "https://github.com/Jonseed/ComfyUI-Detail-Daemon"
#    "https://github.com/Layer-norm/comfyui-lama-remover"
   "https://github.com/LevelPixel/ComfyUI-LevelPixel"
#    "https://github.com/brayevalerien/ComfyUI-resynthesizer"
   "https://github.com/capitan01R/ComfyUI-Flux2Klein-Enhancer"
   "https://github.com/chrisfreilich/virtuoso-nodes"
   "https://github.com/vantagewithai/Vantage-Nodes"
#    "https://github.com/cubiq/ComfyUI_essentials"
   "https://github.com/daxcay/ComfyUI-JDCN"
   "https://github.com/digitaljohn/comfyui-propost"
   "https://github.com/djbielejeski/a-person-mask-generator"
#    "https://github.com/fchangjun/Baidu_Meux_ComfyTools"
#    "https://github.com/gseth/ControlAltAI-Nodes"
#    "https://github.com/jags111/efficiency-nodes-comfyui"
   "https://github.com/kijai/ComfyUI-KJNodes"
#    "https://github.com/lquesada/ComfyUI-Inpaint-CropAndStitch"
   "https://github.com/ltdrdata/ComfyUI-Impact-Pack"
   "https://github.com/ltdrdata/ComfyUI-Impact-Subpack"
   "https://github.com/ltdrdata/was-node-suite-comfyui"
#    "https://github.com/numz/ComfyUI-SeedVR2_VideoUpscaler"
#    "https://github.com/ostris/ComfyUI-Advanced-Vision"
   "https://github.com/skatardude10/ComfyUI-Optical-Realism"
#    "https://github.com/sonnybox/ComfyUI-SuperNodes"
   "https://github.com/ssitu/ComfyUI_UltimateSDUpscale"
#    "https://github.com/storyicon/comfyui_segment_anything"
   "https://github.com/traugdor/ComfyUI-quadMoons-nodes"
   "https://github.com/yolain/ComfyUI-Easy-Use"
   "https://github.com/yorkane/ComfyUI-KYNode"
   "https://github.com/capitan01R/ComfyUI-Krea2T-Enhancer"
#    "https://github.com/DenRakEiw/Latent_Nodes"
   "https://github.com/TiwazM/ComfyUI-Krea2-Turbo-Preset-Sampler"
   "https://github.com/ai-joe-git/ComfyUI-SimpleMegapixels"
)


WORKFLOWS=(
    "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/workflows/flux_dev_example.json"
)



CLIP_MODELS=(
    "https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/clip_l.safetensors"
    "https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/t5xxl_fp16.safetensors"
#    "https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/t5xxl_fp8_e4m3fn.safetensors"
#    "https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/t5xxl_fp8_e4m3fn_scaled.safetensors"
    "https://huggingface.co/zer0int/CLIP-GmP-ViT-L-14/resolve/main/ViT-L-14-TEXT-detail-improved-hiT-GmP-TE-only-HF.safetensors"
#    "https://huggingface.co/zer0int/CLIP-GmP-ViT-L-14/resolve/main/ViT-L-14-BEST-smooth-GmP-TE-only-HF-format.safetensors"

)

TEXT_ENCODER_MODELS=(
#    "https://huggingface.co/Comfy-Org/flux2-klein-9B/resolve/main/split_files/text_encoders/qwen_3_8b_fp8mixed.safetensors"
#    "https://huggingface.co/Comfy-Org/vae-text-encorder-for-flux-klein-9b/resolve/main/split_files/text_encoders/qwen_3_8b.safetensors"
    "https://huggingface.co/Comfy-Org/vae-text-encorder-for-flux-klein-9b/resolve/main/split_files/text_encoders/qwen_3_8b_fp8mixed.safetensors"
    "https://huggingface.co/Comfy-Org/Krea-2/resolve/main/text_encoders/qwen3vl_4b_fp8_scaled.safetensors"
)





CLIPVISION_MODELS=(
#    "https://huggingface.co/Comfy-Org/sigclip_vision_384/resolve/main/sigclip_vision_patch14_384.safetensors"
#    "https://huggingface.co/ostris/ComfyUI-Advanced-Vision/resolve/main/clip_vision/siglip2_so400m_patch16_512.safetensors"
)

STYLE_MODELS=(
#  "https://huggingface.co/black-forest-labs/FLUX.1-Redux-dev/resolve/main/flux1-redux-dev.safetensors"
#  "https://huggingface.co/ostris/Flex.1-alpha-Redux/resolve/main/flex1_redux_siglip2_512.safetensors"
)

LUTS=(
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20%20-%20Gold%20200.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20%20-%20Kodacrome%2064.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Agfa%20Optima.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Agfa%20Ultra%20100.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Cinematic.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Fuji%20Astia.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Hollywood.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Kodachrome.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Moody%20Aqua.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Moody%20Stock.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Polaroid%20Color.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Reversal.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Stylish.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Velvia%20100.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Vibe.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Emulation.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Presetpro%20-%20Fuji%20Film.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Monochrome_Safe_Gentle_Contrast_33.cube"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/luts/Neutral_Identity_33.cube"
)



FONTS=(
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/fonts/SevenSegment.ttf"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/fonts/DSEG14Classic-Bold.ttf"
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/fonts/DSEG14Classic-BoldItalic.ttf"
)


MP3=(
  "https://raw.githubusercontent.com/sk-palani/vastai/refs/heads/main/assets/sound/finish.mp3"
)


UNET_MODELS=(
  "https://huggingface.co/black-forest-labs/FLUX.1-dev/resolve/main/flux1-dev.safetensors"
  "https://civitai.red/api/download/models/2287992?fileId=2181185&token=${CIVITAI_TOKEN}"

)

DIFFUSION_MODELS=(
#  "https://huggingface.co/black-forest-labs/FLUX.2-klein-9b-fp8/resolve/main/flux-2-klein-9b-fp8.safetensors"
  "https://huggingface.co/black-forest-labs/FLUX.2-klein-9B/resolve/main/flux-2-klein-9b.safetensors"
  "https://huggingface.co/Comfy-Org/Krea-2/resolve/main/diffusion_models/krea2_turbo_fp8_scaled.safetensors"
  # kreamania_variant7.safetensors
#  "https://civitai.com/api/download/models/3242185?fileId=3128871&token=${CIVITAI_TOKEN}"
#  "https://civitai.com/api/download/models/3458135?fileId=3359514&token=${CIVITAI_TOKEN}"

  # kreamania_varian8.safetensors
#  "https://civitai.com/api/download/models/3292830?fileId=3177948&token=${CIVITAI_TOKEN}"
#  "https://civitai.com/api/download/models/3305034?fileId=3190059&token=${CIVITAI_TOKEN}"
  # fluxtraitFLUX2KleinFLUXZ_flux2Klein9bV2.safetensors
#  "https://civitai.com/api/download/models/2805234?type=Model&format=SafeTensor&size=full&fp=bf16&token=${CIVITAI_TOKEN}"
#  "https://civitai.com/api/download/models/2631758?type=Model&format=SafeTensor&size=pruned&fp=bf16&token=${CIVITAI_TOKEN}"

#  "https://civitai.com/api/download/models/2766094?type=Model&format=SafeTensor&size=pruned&fp=fp16&token=${CIVITAI_TOKEN}"

)

VAE_MODELS=(
    "https://huggingface.co/black-forest-labs/FLUX.1-dev/resolve/main/ae.safetensors"
    "https://huggingface.co/Comfy-Org/flux2-dev/resolve/main/split_files/vae/flux2-vae.safetensors"
    "https://huggingface.co/Comfy-Org/Krea-2/resolve/main/vae/qwen_image_vae.safetensors"

#    "https://civitai.red/api/download/models/3054852?fileId=2933547&token=${CIVITAI_TOKEN}"
#    "https://civitai.com/api/download/models/2527939?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # nightPhotoHDR_flux1.safetensors
#    "https://civitai.com/api/download/models/2615379?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # flashPhotoFLUXVAE_v10.safetensors
#    "https://civitai.com/api/download/models/1749336?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # krea2RealVae_v10.safetensors
#    "https://civitai.com/api/download/models/3068442?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"


)

LORA_MODELS=(
    # ------------------------------
    # Flux Krea 2
    # ------------------------------
    "https://civitai.com/api/download/models/3473330?fileId=3378046&token=${CIVITAI_TOKEN}"

"https://civitai.com/api/download/models/3423156?fileId=3317587&token=${CIVITAI_TOKEN}"
  "https://civitai.com/api/download/models/2929259?fileId=2808291&token=${CIVITAI_TOKEN}"

  # MOSS_age_slider.safetensors
  "https://civitai.com/api/download/models/3472395?fileId=3376897&token=${CIVITAI_TOKEN}"
  # breast_size_slider-moss-v1.safetensors
  "https://civitai.com/api/download/models/3422994?fileId=3317346&token=${CIVITAI_TOKEN}"

  "https://civitai.com/api/download/models/3478360?fileId=3384132&token=${CIVITAI_TOKEN}"
  # moss_base_expression_concept_v1.safetensors
  "https://civitai.com/api/download/models/3522986?fileId=3441807&token=${CIVITAI_TOKEN}"

  "https://civitai.com/api/download/models/3433342?fileId=3329740&token=${CIVITAI_TOKEN}"

#    expression_slider_0ts-krea2-V1.safetensors
    "https://civitai.com/api/download/models/3349249?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"

#    skin_detail_slider_krea2_ZT-V1.safetensors
    "https://civitai.com/api/download/models/3323867?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"

    # babegenerator.ink-realism_helper.safetensors
    "https://civitai.com/api/download/models/3362520?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # boring_be_gone_v60.safetensors
    "https://civitai.com/api/download/models/3422399?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # krea2_natural_expressions_V2.safetensors
    "https://civitai.com/api/download/models/3350181?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # Crisp_Analog_Vintage.safetensors
    "https://civitai.com/api/download/models/3155331?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # bss_aging_krea2.safetensors
    "https://civitai.com/api/download/models/3362394?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # SummerVibesHM_krea2_epoch8.safetensors
    "https://civitai.com/api/download/models/3065628?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # softwatercolor.safetensors
    "https://civitai.com/api/download/models/3064426?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # BreastSlider-KREA2.safetensors
    "https://civitai.com/api/download/models/3071726?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # age_krea2_loraholic.safetensors
    "https://civitai.com/api/download/models/3067659?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"

    # height_krea2_loraholic.safetensors
    "https://civitai.com/api/download/models/3111503?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"

    # inline-skin-lora-krea-2-raw.safetensors
    "https://huggingface.co/inlineresearch/skin-lora-krea-2-raw/resolve/main/inline-skin-lora-krea-2-raw.safetensors"

    "https://civitai.com/api/download/models/3123867?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"


    # Detailer-KREA2.safetensors
    "https://civitai.com/api/download/models/3068874?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # WeightSlider-KREA2_v2.safetensors
    "https://civitai.com/api/download/models/3110226?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # krea-detail-enhancer-exp.safetensors
    "https://civitai.com/api/download/models/3102079?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # skintone_v2_krea2_loraholic.safetensors
    "https://civitai.com/api/download/models/3187970?fileId=3068609&token=${CIVITAI_TOKEN}"
    # Krea2_TextFusion_Refusal_Reduction.safetensors
    "https://civitai.com/api/download/models/3125118?fileId=3005583&token=${CIVITAI_TOKEN}"
    # MS_transparent_clothing_slider_KR2_V1.safetensors
    "https://civitai.red/api/download/models/3301443?fileId=3186403&token=${CIVITAI_TOKEN}"
    # SEAN_ARCHER_PHOTOSTYLE_epoch_10.safetensors
    "https://civitai.com/api/download/models/3109737?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # ImprovedEvilSmile_Krea2.safetensors
    "https://civitai.com/api/download/models/3105008?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # ultra_real_krea2_v1.safetensors
    "https://civitai.com/api/download/models/3091374?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # RealisticSnapshotKrea2.safetensors
    "https://civitai.com/api/download/models/3084537?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    "https://civitai.com/api/download/models/3371723?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    https://civitai.com/api/download/models/3371723?fileId=3260432

    # commercial advertising photography.safetensors
    "https://civitai.com/api/download/models/3092999?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # wetness_krea2_loraholic.safetensors
    "https://civitai.com/api/download/models/3079282?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # skindetails_krea2_loraholic.safetensors
    "https://civitai.com/api/download/models/3097834?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"

    # ------------------------------
    # Flux2.Klein
    # ------------------------------

    # d4rkbl4ckskin-f2-klein-9b.safetensors
    # "https://civitai.com/api/download/models/3023772?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # busty_bodyshape_flux2_klein_9b_v1.0.safetensors
    "https://civitai.com/api/download/models/3283262?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"

    # V2_flux_klein_4.safetensors
    # "https://civitai.com/api/download/models/2777010?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # V3_flux_klein.safetensors
    # "https://civitai.com/api/download/models/2903375?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # V4_flux_klein.safetensors
    "https://civitai.com/api/download/models/2998669?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"

#    # Chest_9B.safetensors
#    "https://civitai.com/api/download/models/2857549?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # klein_slider_bodyweight_50.safetensors
#    "https://civitai.com/api/download/models/2608738?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # klein_slider_bust.safetensors
#    "https://civitai.com/api/download/models/2617737?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # detail_slider_klein_9b_20260123_065513.safetensors
#    "https://civitai.com/api/download/models/2622287?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # afterdark2_klein.safetensors
#    "https://civitai.com/api/download/models/2648917?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # dark&light_Standard.safetensors
#    "https://civitai.com/api/download/models/2694640?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # lighting.safetensors
#    "https://civitai.com/api/download/models/2736625?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # ColorTone_Standard.safetensors
#    "https://civitai.com/api/download/models/2704067?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # DarkKlein9b_v2BFS_extracted_lora_r256.safetensors
#    "https://civitai.com/api/download/models/2742432?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # hip_size_slider_klein_9b_v1_0.safetensors
#    "https://civitai.com/api/download/models/2744685?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # klein_9b_enhancer_v2.safetensors
#    "https://civitai.com/api/download/models/2746136?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # klein_9b_enhancer_v2.safetensors
#    "https://civitai.com/api/download/models/2900355?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
#    # skin tone.safetensors
#    "https://civitai.com/api/download/models/2920132?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # buttocks.safetensors
#    "https://civitai.com/api/download/models/2872664?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # ass_slider_klein9b_v12_20260216_080807.safetensors
#    "https://civitai.com/api/download/models/2695145?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # voluptuous_slider_klein9b_v05_20260203_155139.safetensors
#    "https://civitai.com/api/download/models/2659307?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # ultra_real_v4.safetensors
#    "https://civitai.com/api/download/models/2846977?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
#
#
#    "https://civitai.com/api/download/models/1413133?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
#    # klein_slider_eyes.safetensors
#    "https://civitai.com/api/download/models/2619978?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
#    "https://civitai.com/api/download/models/2619978?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # FLUX2_KLEIN_UNLOCKED_V1.safetensors
#    "https://civitai.com/api/download/models/2788349?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    #
#    "https://civitai.com/api/download/models/2720914?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # RealSkin.safetensors
#    "https://civitai.com/api/download/models/2848310?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # Indian_Girl_Brown_Eyes_NSFW_epoch_9.safetensors
#    "https://civitai.com/api/download/models/2848560?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # HighDetail.safetensors
#    "https://civitai.com/api/download/models/2960420?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # Professional_studio_quality_epoch_10.safetensors
#    "https://civitai.com/api/download/models/2968520?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # Professional_studio_quality_epoch_10.safetensors
#    "https://civitai.com/api/download/models/2998522?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
#    "https://civitai.com/api/download/models/3008887?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # Purple_Grainy-FK_epoch_12.safetensors
#    "https://civitai.com/api/download/models/2977015?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    #Purple_Grainy_Kr2_AM.safetensors
    "https://civitai.com/api/download/models/3110766?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # Purple_Grainy_KR2_V2_D.safetensors
    "https://civitai.com/api/download/models/3328996?fileId=3215019&token=${CIVITAI_TOKEN}"

    # ------------------------------
    # Flux1.Dev
    # ------------------------------
    # Pandora-RAWr.safetensors
    "https://civitai.com/api/download/models/1943855?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    # Samsung_UltraReal.safetensors
    "https://civitai.com/api/download/models/1755780?fileId=1656529&token=${CIVITAI_TOKEN}"

    "https://civitai.com/api/download/models/827817?fileId=1772963&token=${CIVITAI_TOKEN}"
#    # breast-size2.safetensors
#    "https://civitai.com/api/download/models/932482?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # AntiBlur.safetensors
#    "https://civitai.com/api/download/models/824514?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # expression_helper2.0.safetensors
#    "https://civitai.com/api/download/models/1023284?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    #
#    "https://civitai.com/api/download/models/746602?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # See_through_clothes_FLUX.safetensors
#    "https://civitai.com/api/download/models/1392314?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # The_Body_SFW_KK_Flux.2.klein.9B_000005000.safetensors
#    "https://civitai.com/api/download/models/2882334?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # change_to_raw_photo.safetensors
#    "https://civitai.com/api/download/models/2797560?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # FLUX_Polyhedron_all_Kohya_ss-000001.safetensors
#    "https://civitai.com/api/download/models/812320?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
#    # FluxSideboob.safetensors
#    "https://civitai.com/api/download/models/737532?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # FluxSideboob_Photo.safetensors
#    "https://civitai.com/api/download/models/752200?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
##   aidmaRealisticSkin-FLUX-v0.1.safetensors
#    "https://civitai.com/api/download/models/1301668?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # aidmaFluxProUltra-FLUX-v0.1.safetensors
#    "https://civitai.com/api/download/models/1115050?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # aidmaImageUprader-FLUX-v0.3.safetensors
#    "https://civitai.com/api/download/models/984672?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # flux_vividizer.safetensors
#    "https://civitai.com/api/download/models/742813?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # brlns.safetensors
#    "https://civitai.com/api/download/models/1571699?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # BreastShaper_splendid_droplets_Flux_v3.0-000009.safetensors
#    "https://civitai.com/api/download/models/824319?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
##   Flux_Lora_32F_Breasts.safetensors
#    "https://civitai.com/api/download/models/2554707?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
#    "https://civitai.com/api/download/models/2846977?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
#
#    #   d351_d4rk_Desi_Espresso_Flux_Kohya_V3.safetensors
#    "https://civitai.com/api/download/models/1612200?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
##   SameFace_Fix.safetensors
#    "https://civitai.com/api/download/models/857446?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#
##   Illustration Comic book_(FLUX)_06.safetensors
#    "https://civitai.com/api/download/models/1815533?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
##   Premium_Cinematic_Color-Graded_Portrait_Style__Inspired_by_Brandon_Woelfel.safetensors
#    "https://civitai.com/api/download/models/2127531?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    #   Detailed_Hands-000001.safetensors.0
#    "https://civitai.com/api/download/models/1003317?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
##   ILLUSTRATION (FLUX) - V3.1.safetensors
#      "https://civitai.com/api/download/models/1319198?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # Portrait_Engine v2.0.safetensors
#    "https://civitai.com/api/download/models/2426731?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # screen_eyes.safetensors
#    "https://civitai.com/api/download/models/755383?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # IndianWomanFluxV1.safetensors
#    "https://civitai.com/api/download/models/1312467?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # CleavageHelper-FLUX-rc4.safetensors
#    "https://civitai.com/api/download/models/742855?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # CleavageHelper-FLUX-RC5.safetensors
#    "https://civitai.com/api/download/models/747750?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
#    # CleavageHelper-FLUX-RC5.safetensors
#    "https://civitai.com/api/download/models/1301668?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"


# Moss
    "https://civitai.com/api/download/models/3430181?fileId=3325942&token=${CIVITAI_TOKEN}"


)


ESRGAN_MODELS=(
#    "https://huggingface.co/ai-forever/Real-ESRGAN/resolve/main/RealESRGAN_x4.pth"
)


UPSCALE_MODELS=(
    "https://huggingface.co/Kim2091/UltraSharpV2/resolve/main/4x-UltraSharpV2.pth"
    "https://huggingface.co/Kim2091/UltraSharpV2/resolve/main/4x-UltraSharpV2.safetensors"
    "https://huggingface.co/FacehugmanIII/4x_foolhardy_Remacri/resolve/main/4x_foolhardy_Remacri.pth"
    "https://huggingface.co/Akumetsu971/SD_Anime_Futuristic_Armor/resolve/main/4x_NMKD-Siax_200k.pth"
    "https://huggingface.co/uwg/upscaler/resolve/main/ESRGAN/4x_NMKD-Superscale-SP_178000_G.pth"
    "https://huggingface.co/mp3pintyo/upscale/resolve/main/4xNomos2_hq_drct-l.pth"
    "https://github.com/starinspace/StarinspaceUpscale/releases/download/Models/4xPurePhoto-span.pth"
    "https://huggingface.co/notkenski/upscalers/resolve/main/1xSkinContrast-High-SuperUltraCompact.pth"
    "https://huggingface.co/uwg/upscaler/resolve/main/ESRGAN/4x_NickelbackFS_72000_G.pth"
    "https://huggingface.co/uwg/upscaler/blob/main/ESRGAN/4xNomos8kDAT.pth"
    "https://huggingface.co/uwg/upscaler/resolve/main/ESRGAN/OmniSR_X2_DIV2K.safetensors"
)

CONTROLNET_MODELS=(
    "https://huggingface.co/Kijai/flux-fp8/resolve/main/flux_shakker_labs_union_pro-fp8_e4m3fn.safetensors"
#    "https://civitai.com/api/download/models/1307407?type=Model&format=SafeTensor&token=${CIVITAI_TOKEN}"
    "https://huggingface.co/jasperai/Flux.1-dev-Controlnet-Upscaler/resolve/main/diffusion_pytorch_model.safetensors"
)

ULTRALYTICS_SEGS_MODELS=(
  "https://huggingface.co/Bingsu/adetailer/resolve/main/face_yolov8n_v2.pt"
  "https://huggingface.co/Bingsu/adetailer/resolve/main/face_yolov9c.pt"
  "https://huggingface.co/Bingsu/adetailer/resolve/main/hand_yolov9c.pt"
  "https://huggingface.co/Bingsu/adetailer/resolve/main/hand_yolov9c.pt"
  "https://huggingface.co/jags/yolov8_model_segmentation-set/resolve/main/skin_yolov8m-seg_400.pt"
  "https://civitai.com/api/download/models/1324778?type=Model&format=PickleTensor"
  "https://huggingface.co/ashllay/YOLO_Models/resolve/main/segm/unwanted-3x.pt"

)

ULTRALYTICS_BBOX_MODELS=(
  "https://huggingface.co/Tenofas/ComfyUI/resolve/main/ultralytics/bbox/face_yolov8n_v2.pt"
  "https://huggingface.co/Bingsu/adetailer/resolve/main/hand_yolov9c.pt"
  "https://huggingface.co/ashllay/YOLO_Models/resolve/main/bbox/Eyeful_v2-Paired.pt"
  "https://huggingface.co/ashllay/YOLO_Models/resolve/main/bbox/face_yolov8m.pt"
)

SAM_MODELS=(
  "https://huggingface.co/datasets/Gourieff/ReActor/resolve/main/models/sams/sam_vit_b_01ec64.pth"
)



### DO NOT EDIT BELOW HERE UNLESS YOU KNOW WHAT YOU ARE DOING ###

function provisioning_start() {
    if [[ ! -d /opt/environments/python ]]; then
        export MAMBA_BASE=true
    fi
    source /opt/ai-dock/etc/environment.sh
    source /opt/ai-dock/bin/venv-set.sh comfyui

    provisioning_print_header
    provisioning_get_apt_packages
    provisioning_get_pip_packages
    provisioning_get_nodes
    provisioning_get_models \
        "${WORKSPACE}/ComfyUI/models/checkpoints" \
        "${CHECKPOINT_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/loras" \
        "${LORA_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/luts" \
        "${LUTS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/custom_nodes/comfyui_essentials/fonts/" \
        "${FONTS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/custom_nodes/comfyui_custom_scripts/web/js/assets/" \
        "${MP3[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/vae" \
        "${VAE_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/clip" \
        "${CLIP_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/text_encoders" \
        "${TEXT_ENCODER_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/clip_vision" \
        "${CLIPVISION_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/style_models" \
        "${STYLE_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/esrgan" \
        "${ESRGAN_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/upscale_models" \
        "${UPSCALE_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/sams" \
        "${SAM_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/ultralytics/segm" \
        "${ULTRALYTICS_SEGS_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/ultralytics/bbox" \
        "${ULTRALYTICS_BBOX_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/controlnet" \
        "${CONTROLNET_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/unet" \
        "${UNET_MODELS[@]}"
    provisioning_get_models \
        "${COMFYUI_DIR}/models/diffusion_models" \
        "${DIFFUSION_MODELS[@]}"
    provisioning_print_end
    echo 'grep trycloud /var/log/supervisor/quicktunnel-*' > "${WORKSPACE}/l"
    chmod +x  "${WORKSPACE}/l"
    provisioning_get_workflows
    provisioning_print_end
    touch "${WORKSPACE}/.noprovisioning"
}

function pip_install() {
    if [[ -z $MAMBA_BASE ]]; then
            "$COMFYUI_VENV_PIP" install --no-cache-dir "$@"
        else
            micromamba run -n comfyui pip install --no-cache-dir "$@"
        fi
}

function provisioning_get_apt_packages() {
    sudo apt-get update --fix-missing
    if [[ -n $APT_PACKAGES ]]; then
        for package in "${APT_PACKAGES[@]}"; do
            if ! dpkg -l | grep -qw "$package"; then
                echo "$package is not installed. Installing now..."
                sudo apt-get install -y "$package"
            else
                echo "$package is already installed."
            fi
        done
    fi
}

function provisioning_get_pip_packages() {
    if [[ -n $PIP_PACKAGES ]]; then
        source "${COMFYUI_VENV_DIR}/bin/activate"
        for package in "${PIP_PACKAGES[@]}"; do
            if ! pip show "$package" > /dev/null 2>&1; then
                echo "$package is not installed. Installing now..."
                pip install "$package"
            else
                echo "$package is already installed."
            fi
        done
    fi
}

function provisioning_get_nodes() {
    source "${COMFYUI_VENV_DIR}/bin/activate"
    for repo in "${NODES[@]}"; do
        dir="${repo##*/}"
        dir="${dir,,}"
        path="${COMFYUI_DIR}/custom_nodes/${dir}"
        requirements="${path}/requirements.txt"
        if [[ -d $path ]]; then
            if [[ ${AUTO_UPDATE,,} != "false" ]]; then
                printf "Updating node: %s...\n" "${repo}"
                ( cd "$path" && git pull )
                if [[ -e $requirements ]]; then
                   pip_install -r "$requirements"
                fi
            fi
        else
            printf "Downloading node: %s...\n" "${repo}"
            git clone "${repo}" "${path}" --recursive
            if [[ -e $requirements ]]; then
                pip_install -r "${requirements}"
            fi
        fi
    done
}

function provisioning_get_workflows() {
    for repo in "${WORKFLOWS[@]}"; do
        dir=$(basename "$repo" .git)
        path="${COMFYUI_DIR}/user/default/workflows/${dir}"
        if [[ -d "$path" ]]; then
            if [[ ${AUTO_UPDATE,,} != "false" ]]; then
                printf "Updating workflows: %s...\n" "${repo}"
                ( cd "$path" && git pull )
            fi
        else
            printf "Cloning workflows: %s...\n" "${repo}"
            git clone "$repo" "$path"
        fi
    done
}

function provisioning_get_default_workflow() {
    mkdir -p "${WORKSPACE}/web/scripts"
    mkdir -p "${WORKSPACE}/scripts"
    curl -L -o "${WORKSPACE}/scripts/submit_prompt.sh" "${CRON_SCRIPT}"
    curl -L -o "${WORKSPACE}/scripts/Workflow_API.json" "${DEFAULT_WORKFLOW}"

    if [[ -n $DEFAULT_WORKFLOW ]]; then
        workflow_json=$(curl -s "$DEFAULT_WORKFLOW")
        if [[ -n $workflow_json ]]; then
            echo "export const defaultGraph = $workflow_json;" > /opt/ComfyUI/web/scripts/defaultGraph.js
            echo "export const defaultGraph = $workflow_json;" > "${workflows_dir}/defaultGraph.js"
            echo "export const defaultGraph = $workflow_json;" > "${COMFYUI_DIR}/web/scripts/defaultGraph.js"
        fi
    fi
    if [[ -f "${workflows_dir}/latest.json" ]]; then
        workflow_json=$(cat "${workflows_dir}/latest.json")
        if [[ -n $workflow_json ]]; then
            echo "export const defaultGraph = $workflow_json;" > /opt/ComfyUI/web/scripts/defaultGraph.js
            echo "export const defaultGraph = $workflow_json;" > "${workflows_dir}/defaultGraph.js"
            echo "export const defaultGraph = $workflow_json;" > "${COMFYUI_DIR}/web/scripts/defaultGraph.js"
        fi
    fi
}

function provisioning_get_models() {
    if [[ -z $2 ]]; then return 1; fi

    dir="$1"
    mkdir -p "$dir"
    shift
    arr=("$@")
    printf "Downloading %s model(s) to %s...\n" "${#arr[@]}" "$dir"
    for url in "${arr[@]}"; do
        printf "Downloading: %s\n" "${url}"
        provisioning_download "${url}" "${dir}"
        printf "\n"
    done
}

function provisioning_print_header() {
    printf "\n##############################################\n#                                            #\n#          Provisioning container            #\n#                                            #\n#         This will take some time           #\n#                                            #\n# Your container will be ready on completion #\n#                                            #\n##############################################\n\n"
    if [[ $DISK_GB_ALLOCATED -lt $DISK_GB_REQUIRED ]]; then
        printf "WARNING: Your allocated disk size (%sGB) is below the recommended %sGB - Some models will not be downloaded\n" "$DISK_GB_ALLOCATED" "$DISK_GB_REQUIRED"
    fi
}

function provisioning_print_end() {
    printf "\nProvisioning complete:  Web UI will start now\n\n"
}

function provisioning_has_valid_hf_token() {
    [[ -n "$HF_TOKEN" ]] || return 1
    url="https://huggingface.co/api/whoami-v2"

    response=$(curl -o /dev/null -s -w "%{http_code}" -X GET "$url" \
        -H "Authorization: Bearer $HF_TOKEN" \
        -H "Content-Type: application/json")

    # Check if the token is valid
    if [ "$response" -eq 200 ]; then
        return 0
    else
        return 1
    fi
}

function provisioning_has_valid_civitai_token() {
    [[ -n "$CIVITAI_TOKEN" ]] || return 1
    url="https://civitai.com/api/v1/models?hidden=1&limit=1"

    response=$(curl -o /dev/null -s -w "%{http_code}" -X GET "$url" \
        -H "Authorization: Bearer $CIVITAI_TOKEN" \
        -H "Content-Type: application/json")

    # Check if the token is valid
    if [ "$response" -eq 200 ]; then
        return 0
    else
        return 1
    fi
}

# Download from $1 URL to $2 file path
function provisioning_download() {

  URL="$1"
  DEST="$2"
  DOTBYTES="${3:-4M}"
  AUTH_HEADER=""
  mkdir -p "${DEST}"
  if [[ $URL =~ ^https://([a-zA-Z0-9_-]+\.)?huggingface\.co(/|$|\?) ]]; then
    [[ -n $HF_TOKEN ]] && AUTH_HEADER="Authorization: Bearer $HF_TOKEN"
    wget ${AUTH_HEADER:+--header="$AUTH_HEADER"} -qnc --content-disposition --show-progress -e dotbytes="$DOTBYTES" -P "$DEST" "$URL"
  elif [[ $URL =~ ^https://([a-zA-Z0-9_-]+\.)?civitai\.com(/|$|\?) ]]; then
    if [[ -n $CIVITAI_TOKEN ]]; then
        cd "$DEST"
        axel "$URL"
        cd - > /dev/null
    else
        wget -qnc --content-disposition --show-progress -e dotbytes="$DOTBYTES" -P "$DEST" "$URL"
    fi

  else
    wget -qnc --content-disposition --show-progress -e dotbytes="$DOTBYTES" -P "$DEST" "$URL"
  fi

}

provisioning_get_apt_packages
#provisioning_get_nodes
#provisioning_get_pip_packages
#provisioning_start
#pip install -r "${WORKSPACE}/ComfyUI/requirements.txt"

# Allow user to disable provisioning if they started with a script they didn't want
if [[ ! -f "${WORKSPACE}/.noprovisioning" ]]; then
    provisioning_start
    pip install -r "${WORKSPACE}/ComfyUI/requirements.txt"
fi


"${COMFYUI_VENV_PYTHON}" -m pip install -r "${COMFYUI_DIR}/requirements.txt"
#opencv-contrib-python
provisioning_get_default_workflow

## while loop to check queue every 60 seconds

#wget --header="Authorization: Bearer $HF_TOKEN" https://huggingface.co/black-forest-labs/FLUX.2-klein-9B/resolve/main/flux-2-klein-9b.safetensors
#wget --header="Authorization: Bearer $HF_TOKEN" "https://huggingface.co/black-forest-labs/FLUX.2-klein-9b-fp8/resolve/main/flux-2-klein-9b-fp8.safetensors"
#wget --header="Authorization: Bearer $HF_TOKEN" "https://huggingface.co/Comfy-Org/flux2-klein-9B/resolve/main/split_files/text_encoders/qwen_3_8b_fp8mixed.safetensors"
#wget --header="Authorization: Bearer $HF_TOKEN" https://huggingface.co/Comfy-Org/flux2-dev/resolve/main/split_files/vae/flux2-vae.safetensors
#wget --header="Authorization: Bearer $HF_TOKEN" "https://huggingface.co/zer0int/CLIP-GmP-ViT-L-14/resolve/main/ViT-L-14-TEXT-detail-improved-hiT-GmP-TE-only-HF.safetensors"
#wget --header="Authorization: Bearer $HF_TOKEN" "https://huggingface.co/comfyanonymous/flux_text_encoders/resolve/main/t5xxl_fp16.safetensors"
#wget --header="Authorization: Bearer $HF_TOKEN" "https://huggingface.co/black-forest-labs/FLUX.1-dev/resolve/main/flux1-dev.safetensors"
#wget --header="Authorization: Bearer $HF_TOKEN"  "https://huggingface.co/Comfy-Org/flux2-klein-9B/resolve/main/split_files/text_encoders/qwen_3_8b_fp8mixed.safetensors"
#wget --header="Authorization: Bearer $HF_TOKEN"  "https://huggingface.co/Comfy-Org/Krea-2/resolve/main/diffusion_models/krea2_turbo_fp8_scaled.safetensors"

#axel --header="Authorization: Bearer $HF_TOKEN"  "https://huggingface.co/Comfy-Org/Krea-2/resolve/main/vae/qwen_image_vae.safetensors"

#WORKSPACE=/workspace/
# * * * * * /workspace/scripts/submit_prompt.sh >> /workspace/crontab.log
# * * * * * /workspace/submit_prompt.sh >> /workspace/crontab.log
chmod +x "${WORKSPACE}scripts/submit_prompt.sh"

set -f
JOB="* * * * * ${WORKSPACE}scripts/submit_prompt.sh >> ${WORKSPACE}crontab.log 2>&1"

sudo bash -c "cat > /tmp/workspace.cron <<EOF
WORKSPACE=${WORKSPACE}
${JOB}
EOF

crontab /tmp/workspace.cron
rm /tmp/workspace.cron"

set +f

sudo service cron start

sudo supervisorctl stop 'cf_quicktunnel:="cf_quicktunnel_0"'
sudo supervisorctl stop 'cf_quicktunnel:="cf_quicktunnel_1"'
sudo supervisorctl stop 'cf_quicktunnel:="cf_quicktunnel_2"'
sudo supervisorctl stop 'cf_quicktunnel:="cf_quicktunnel_3"'
sudo supervisorctl stop 'jupyter'



# supervisorctl restart 'cf_quicktunnel:="cf_quicktunnel_0"'
# supervisorctl restart 'cf_quicktunnel:="cf_quicktunnel_1"'
# supervisorctl restart 'cf_quicktunnel:="cf_quicktunnel_2"'
# supervisorctl restart 'cf_quicktunnel:="cf_quicktunnel_3"'

## wait for port to be available
# wait for port 18188 and 18384 to be available
while ! nc -z localhost 18188; do
    sleep 1
done
while ! nc -z localhost 18384; do
    sleep 1
done

nohup  socat TCP-LISTEN:18000,fork,reuseaddr TCP:127.0.0.1:1111 &
sleep 2
nohup  socat TCP-LISTEN:19000,fork,reuseaddr TCP:127.0.0.1:18188 &
sleep 2
nohup  socat TCP-LISTEN:8188,fork,reuseaddr TCP:127.0.0.1:18188 &
sleep 2
nohup  socat TCP-LISTEN:20000,fork,reuseaddr TCP:127.0.0.1:18384 &
sleep 2

nohup  socat TCP-LISTEN:21000,fork,reuseaddr TCP:127.0.0.1:18888 &
sleep 2

#
#photograph of an Indian woman, v1dhya5. Preserve her facial identity, facial structure, expression, apparent age, hairstyle, body proportions, pose, clothing, accessories, composition, and overall appearance exactly as established in the input image.
#
#Maintain authentic melanin-rich South Indian skin tones with realistic matte photographic rendering, natural tonal variation, restrained specular highlights, and subtle photographic texture. Preserve natural pores, fine lines, freckles, moles, and all existing skin characteristics without exaggerating or removing them.
#
#Maintain realistic photographic lighting with soft highlight roll-off, smooth shadow transitions, balanced dynamic range, natural color reproduction, and accurate white balance. Preserve the original photographic style while improving only photographic fidelity and consistency.
#
#Maintain moderate optical sharpness with realistic lens rendering, clean local contrast, balanced micro-contrast, and authentic mid-2010s professional DSLR image quality.
#
#Preserve the existing clothing design, garment type, colors, patterns, embroidery, lace, jewelry, accessories, transparency, seams, stitching, folds, drape, and overall construction exactly as established in the input image.
#
#Treat the clothing as physically constructed garments rather than a flat surface over the body. Preserve the natural thickness, separation, and spatial relationship between visible and underlying garment layers. Where one garment or fabric layer overlaps another, maintain subtle depth, relief, overlap, compression, and soft contact shadows between the layers.
#
#Allow concealed underlying layers to influence the shape of the outer fabric naturally without making hidden garments unnecessarily visible. The outer fabric should follow the structure beneath it through subtle changes in contour, tension, thickness, and shadow rather than appearing uniformly flat against the body.
#
#Clothing should respond naturally to gravity, body contact, tension, compression, and movement. Folds should form from realistic attachment points, pressure areas, seams, hems, gathered sections, and points of support. Heavier or layered fabrics should form broader structural folds, while lighter fabrics should form finer, softer folds.
#
#Preserve realistic separation at hems, borders, seams, pleats, waistbands, overlapping panels, blouse edges, and other garment boundaries. Avoid painted-on wrinkles, perfectly parallel folds, uniformly smooth surfaces, or repeated artificial folds.
#
#Preserve realistic material response appropriate to the existing fabric. Maintain natural matte or subdued reflections without introducing plastic, wet-look, or excessively glossy surfaces. Do not exaggerate textile weave, embroidery, microtexture, sharpness, or artificial fabric detail.
#
#A tiny black mole on the chin. She has naturally dark, supple, non-oily skin.
#
#-- body description --
#
#She has a naturally voluptuous hourglass figure, approximately 5'8" (173 cm) tall and 160 lb (72 kg), with proportionate curves, thick thighs, and a mature, healthy physique. Preserve the source garment silhouette and design while allowing the clothing to conform naturally to the body and interact realistically with underlying layers, gravity, tension, and compression.
#
#
#Refine only photographic realism. Do not beautify, reshape, age, de-age, stylize, smooth skin, enhance makeup, alter facial geometry, modify body proportions, change expression, alter clothing design, introduce new textures, increase skin micro-detail, or generate new artifacts.

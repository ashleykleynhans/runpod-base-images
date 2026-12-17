variable "REGISTRY" {
    default = "docker.io"
}

variable "REGISTRY_USER" {
    default = "ashleykza"
}

variable "RELEASE" {
    default = "2.7.2"
}

variable "RUNPODCTL_VERSION" {
    default = "v3.2.0"
}

group "default" {
    targets = [
        "py311-cu124-torch260",
        "py312-cu124-torch260",

        "py311-cu132-torch2160",
        "py312-cu132-torch2160",
        "py313-cu132-torch2160",
        "py314-cu132-torch2160",
        "py315-cu132-torch2160"
    ]
}

group "all" {
    targets = [
        "py310-cu121-torch212",
        "py310-cu121-torch222",
        "py310-cu121-torch231",
        "py310-cu124-torch260",

        "py311-cu124-torch260",
        "py311-cu128-torch270",
        "py311-cu128-torch271",
        "py311-cu128-torch280",
        "py311-cu128-torch291",
        "py311-cu128-torch2100",

        "py312-cu124-torch260",
        "py312-cu128-torch270",
        "py312-cu128-torch271",
        "py312-cu128-torch280",
        "py312-cu128-torch291",
        "py312-cu128-torch2100",

        "py313-cu128-torch291",
        "py313-cu128-torch2100",

        "py311-cu128-torch2110",
        "py312-cu128-torch2110",
        "py313-cu128-torch2110",

        "py311-cu129-torch2121",
        "py312-cu129-torch2121",
        "py313-cu129-torch2121",

        "py311-cu129-torch2130",
        "py312-cu129-torch2130",
        "py313-cu129-torch2130",

        "py311-cu130-torch2141",
        "py312-cu130-torch2141",
        "py313-cu130-torch2141",
        "py314-cu130-torch2141",

        "py311-cu132-torch2150",
        "py312-cu132-torch2150",
        "py313-cu132-torch2150",
        "py314-cu132-torch2150",
        "py315-cu132-torch2150",

        "py311-cu132-torch2160",
        "py312-cu132-torch2160",
        "py313-cu132-torch2160",
        "py314-cu132-torch2160",
        "py315-cu132-torch2160"
    ]
}

target "py310-cu121-torch212" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.10-cuda12.1.1-torch2.1.2"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.1.1-cudnn8-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.1"
        PYTHON_VERSION        = "3.10"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu121"
        TORCH_VERSION         = "2.1.2+cu121"
        XFORMERS_VERSION      = "0.0.23.post1"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py310-cu121-torch222" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.10-cuda12.1.1-torch2.2.2"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.1.1-cudnn8-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.1"
        PYTHON_VERSION        = "3.10"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu121"
        TORCH_VERSION         = "2.2.2+cu121"
        XFORMERS_VERSION      = "0.0.25.post1"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py310-cu121-torch231" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.10-cuda12.1.1-torch2.3.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.1.1-cudnn8-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.1"
        PYTHON_VERSION        = "3.10"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu121"
        TORCH_VERSION         = "2.3.1+cu121"
        XFORMERS_VERSION      = "0.0.27"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py310-cu124-torch260" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.10-cuda12.4.1-torch2.6.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.4.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.4"
        PYTHON_VERSION        = "3.10"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu124"
        TORCH_VERSION         = "2.6.0+cu124"
        XFORMERS_VERSION      = "0.0.29.post3"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu124-torch260" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda12.4.1-torch2.6.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.4.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.4"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu124"
        TORCH_VERSION         = "2.6.0+cu124"
        XFORMERS_VERSION      = "0.0.29.post3"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu128-torch270" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda12.8.1-torch2.7.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.7.0+cu128"
        XFORMERS_VERSION      = "0.0.30"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu128-torch271" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda12.8.1-torch2.7.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.7.1+cu128"
        XFORMERS_VERSION      = "0.0.31"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu128-torch280" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda12.8.1-torch2.8.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.8.0+cu128"
        XFORMERS_VERSION      = "0.0.32.post2"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu128-torch291" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda12.8.1-torch2.9.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.9.1+cu128"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu128-torch2100" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda12.8.1-torch2.10.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.10.0+cu128"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu124-torch260" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.4.1-torch2.6.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.4.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.4"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu124"
        TORCH_VERSION         = "2.6.0+cu124"
        XFORMERS_VERSION      = "0.0.29.post3"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu128-torch270" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.8.1-torch2.7.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.7.0+cu128"
        XFORMERS_VERSION      = "0.0.30"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu128-torch271" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.8.1-torch2.7.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.7.1+cu128"
        XFORMERS_VERSION      = "0.0.31"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu128-torch280" {
    dockerfile = "./dockerfiles/with-xformers-cuxxx/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.8.1-torch2.8.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.8.0+cu128"
        XFORMERS_VERSION      = "0.0.32.post2"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu128-torch291" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.8.1-torch2.9.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.9.1+cu128"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu128-torch2100" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.8.1-torch2.10.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.10.0+cu128"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu128-torch2110" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda12.8.1-torch2.11.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.11.0+cu128"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu128-torch2110" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.8.1-torch2.11.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.11.0+cu128"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py313-cu128-torch2110" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.13-cuda12.8.1-torch2.11.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.13"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.11.0+cu128"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py313-cu128-torch291" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.13-cuda12.8.1-torch2.9.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.13"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.9.1+cu128"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py313-cu128-torch2100" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.13-cuda12.8.1-torch2.10.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.8.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.8"
        PYTHON_VERSION        = "3.13"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu128"
        TORCH_VERSION         = "2.10.0+cu128"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu129-torch2121" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda12.9.1-torch2.12.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.9.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.9"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu129"
        TORCH_VERSION         = "2.12.1+cu129"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu129-torch2121" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.9.1-torch2.12.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.9.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.9"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu129"
        TORCH_VERSION         = "2.12.1+cu129"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py313-cu129-torch2121" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.13-cuda12.9.1-torch2.12.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.9.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.9"
        PYTHON_VERSION        = "3.13"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu129"
        TORCH_VERSION         = "2.12.1+cu129"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu129-torch2130" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda12.9.1-torch2.13.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.9.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.9"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu129"
        TORCH_VERSION         = "2.13.0+cu129"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu129-torch2130" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda12.9.1-torch2.13.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.9.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.9"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu129"
        TORCH_VERSION         = "2.13.0+cu129"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py313-cu129-torch2130" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.13-cuda12.9.1-torch2.13.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:12.9.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "12.9"
        PYTHON_VERSION        = "3.13"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu129"
        TORCH_VERSION         = "2.13.0+cu129"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu130-torch2141" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda13.0.3-torch2.14.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.0.3-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.0"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu130"
        TORCH_VERSION         = "2.14.1+cu130"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu130-torch2141" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda13.0.3-torch2.14.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.0.3-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.0"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu130"
        TORCH_VERSION         = "2.14.1+cu130"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py313-cu130-torch2141" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.13-cuda13.0.3-torch2.14.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.0.3-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.0"
        PYTHON_VERSION        = "3.13"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu130"
        TORCH_VERSION         = "2.14.1+cu130"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py314-cu130-torch2141" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.14-cuda13.0.3-torch2.14.1"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.0.3-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.0"
        PYTHON_VERSION        = "3.14"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu130"
        TORCH_VERSION         = "2.14.1+cu130"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu132-torch2150" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda13.2.1-torch2.15.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.2.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.2"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu132"
        TORCH_VERSION         = "2.15.0+cu132"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu132-torch2150" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda13.2.1-torch2.15.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.2.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.2"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu132"
        TORCH_VERSION         = "2.15.0+cu132"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py313-cu132-torch2150" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.13-cuda13.2.1-torch2.15.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.2.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.2"
        PYTHON_VERSION        = "3.13"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu132"
        TORCH_VERSION         = "2.15.0+cu132"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py314-cu132-torch2150" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.14-cuda13.2.1-torch2.15.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.2.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.2"
        PYTHON_VERSION        = "3.14"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu132"
        TORCH_VERSION         = "2.15.0+cu132"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py315-cu132-torch2150" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.15-cuda13.2.1-torch2.15.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.2.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.2"
        PYTHON_VERSION        = "3.15"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu132"
        TORCH_VERSION         = "2.15.0+cu132"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py311-cu132-torch2160" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.11-cuda13.2.1-torch2.16.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.2.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.2"
        PYTHON_VERSION        = "3.11"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu132"
        TORCH_VERSION         = "2.16.0+cu132"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py312-cu132-torch2160" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.12-cuda13.2.1-torch2.16.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.2.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.2"
        PYTHON_VERSION        = "3.12"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu132"
        TORCH_VERSION         = "2.16.0+cu132"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py313-cu132-torch2160" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.13-cuda13.2.1-torch2.16.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.2.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.2"
        PYTHON_VERSION        = "3.13"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu132"
        TORCH_VERSION         = "2.16.0+cu132"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py314-cu132-torch2160" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.14-cuda13.2.1-torch2.16.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.2.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.2"
        PYTHON_VERSION        = "3.14"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu132"
        TORCH_VERSION         = "2.16.0+cu132"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

target "py315-cu132-torch2160" {
    dockerfile = "./dockerfiles/without-xformers/Dockerfile"
    tags = ["${REGISTRY}/${REGISTRY_USER}/runpod-base:${RELEASE}-python3.15-cuda13.2.1-torch2.16.0"]
    args = {
        BASE_IMAGE            = "nvidia/cuda:13.2.1-cudnn-devel-ubuntu22.04"
        REQUIRED_CUDA_VERSION = "13.2"
        PYTHON_VERSION        = "3.15"
        RELEASE               = "${RELEASE}"
        INDEX_URL             = "https://download.pytorch.org/whl/cu132"
        TORCH_VERSION         = "2.16.0+cu132"
        RUNPODCTL_VERSION     = "${RUNPODCTL_VERSION}"
    }
    platforms = ["linux/amd64"]
    annotations = ["org.opencontainers.image.authors=${REGISTRY_USER}"]
}

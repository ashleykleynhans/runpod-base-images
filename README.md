# Docker base images for RunPod templates

## Target Images

| Image                 | Ubuntu    | CUDA | Python | Torch  | xformers      |
|-----------------------|-----------|------|--------|--------|---------------|
| py310-cu121-torch212  | 22.04 LTS | 12.1 | 3.10   | 2.1.2  | 0.0.23.post1  |
| py310-cu121-torch222  | 22.04 LTS | 12.1 | 3.10   | 2.2.2  | 0.0.25.post1  |
| py310-cu121-torch231  | 22.04 LTS | 12.1 | 3.10   | 2.3.1  | 0.0.27        |
| py310-cu124-torch260  | 22.04 LTS | 12.4 | 3.10   | 2.6.0  | 0.0.29.post3  |
| py311-cu124-torch260  | 22.04 LTS | 12.4 | 3.11   | 2.6.0  | 0.0.29.post3  |
| py311-cu128-torch270  | 22.04 LTS | 12.8 | 3.11   | 2.7.0  | 0.0.30        |
| py311-cu128-torch271  | 22.04 LTS | 12.8 | 3.11   | 2.7.1  | 0.0.31        |
| py311-cu128-torch280  | 22.04 LTS | 12.8 | 3.11   | 2.8.0  | 0.0.32.post2  |
| py311-cu128-torch291  | 22.04 LTS | 12.8 | 3.11   | 2.9.1  | N/A           |
| py311-cu128-torch2100 | 22.04 LTS | 12.8 | 3.11   | 2.10.0 | N/A           |
| py311-cu128-torch2110 | 22.04 LTS | 12.8 | 3.11   | 2.11.0 | N/A           |
| py311-cu129-torch2121 | 22.04 LTS | 12.9 | 3.11   | 2.12.1 | N/A           |
| py311-cu129-torch2130 | 22.04 LTS | 12.9 | 3.11   | 2.13.0 | N/A           |
| py311-cu130-torch2141 | 22.04 LTS | 13.0 | 3.11   | 2.14.1 | N/A           |
| py311-cu132-torch2150 | 22.04 LTS | 13.2 | 3.11   | 2.15.0 | N/A           |
| py311-cu132-torch2160 | 22.04 LTS | 13.2 | 3.11   | 2.16.0 | N/A           |
| py312-cu124-torch260  | 22.04 LTS | 12.4 | 3.12   | 2.6.0  | 0.0.29.post3  |
| py312-cu128-torch270  | 22.04 LTS | 12.8 | 3.12   | 2.7.0  | 0.0.30        |
| py312-cu128-torch271  | 22.04 LTS | 12.8 | 3.12   | 2.7.1  | 0.0.31        |
| py312-cu128-torch280  | 22.04 LTS | 12.8 | 3.12   | 2.8.0  | 0.0.32.post2  |
| py312-cu128-torch291  | 22.04 LTS | 12.8 | 3.12   | 2.9.1  | N/A           |
| py312-cu128-torch2100 | 22.04 LTS | 12.8 | 3.12   | 2.10.0 | N/A           |
| py312-cu128-torch2110 | 22.04 LTS | 12.8 | 3.12   | 2.11.0 | N/A           |
| py312-cu129-torch2121 | 22.04 LTS | 12.9 | 3.12   | 2.12.1 | N/A           |
| py312-cu129-torch2130 | 22.04 LTS | 12.9 | 3.12   | 2.13.0 | N/A           |
| py312-cu130-torch2141 | 22.04 LTS | 13.0 | 3.12   | 2.14.1 | N/A           |
| py312-cu132-torch2150 | 22.04 LTS | 13.2 | 3.12   | 2.15.0 | N/A           |
| py312-cu132-torch2160 | 22.04 LTS | 13.2 | 3.12   | 2.16.0 | N/A           |
| py313-cu128-torch291  | 22.04 LTS | 12.8 | 3.13   | 2.9.1  | N/A           |
| py313-cu128-torch2100 | 22.04 LTS | 12.8 | 3.13   | 2.10.0 | N/A           |
| py313-cu128-torch2110 | 22.04 LTS | 12.8 | 3.13   | 2.11.0 | N/A           |
| py313-cu129-torch2121 | 22.04 LTS | 12.9 | 3.13   | 2.12.1 | N/A           |
| py313-cu129-torch2130 | 22.04 LTS | 12.9 | 3.13   | 2.13.0 | N/A           |
| py313-cu130-torch2141 | 22.04 LTS | 13.0 | 3.13   | 2.14.1 | N/A           |
| py313-cu132-torch2150 | 22.04 LTS | 13.2 | 3.13   | 2.15.0 | N/A           |
| py313-cu132-torch2160 | 22.04 LTS | 13.2 | 3.13   | 2.16.0 | N/A           |
| py314-cu130-torch2141 | 22.04 LTS | 13.0 | 3.14   | 2.14.1 | N/A           |
| py314-cu132-torch2150 | 22.04 LTS | 13.2 | 3.14   | 2.15.0 | N/A           |
| py314-cu132-torch2160 | 22.04 LTS | 13.2 | 3.14   | 2.16.0 | N/A           |
| py315-cu132-torch2150 | 22.04 LTS | 13.2 | 3.15   | 2.15.0 | N/A           |
| py315-cu132-torch2160 | 22.04 LTS | 13.2 | 3.15   | 2.16.0 | N/A           |

## Pre-installed applications

* [Jupyter Lab](https://github.com/jupyterlab/jupyterlab)
* [code-server](https://github.com/coder/code-server)
* [Node.js](https://nodejs.org/) 22 LTS
* [runpodctl](https://github.com/runpod/runpodctl)
* [OhMyRunPod](https://github.com/kodxana/OhMyRunPod)
* [RunPod File Uploader](https://github.com/kodxana/RunPod-FilleUploader)
* [croc](https://github.com/schollz/croc)
* [rclone](https://rclone.org/)

## Building the Docker image

> [!NOTE]
> You will need to edit the `docker-bake.hcl` file and update `REGISTRY_USER`,
> and `RELEASE`.  You can obviously edit the other values too, but these
> are the most important ones.

```bash
# Clone the repo
git clone https://github.com/ashleykleynhans/runpod-base-images.git

# Log in to Docker Hub
docker login

# Build the default images, tag the images, and push the images to Docker Hub
docker buildx bake -f docker-bake.hcl --push

# Build ALL images, tag the images, and push the images to Docker Hub
docker buildx bake -f docker-bake.hcl all --push

# Build a specific target for a different user, registry and release version
REGISTRY=ghcr.io REGISTRY_USER=my_gh_user RELEASE=x.y.z docker buildx bake \
    -f docker-bake.hcl --push py312-cu128-torch271
```

## Acknowledgements

A special word of thanks to [Madiator2011](https://github.com/kodxana) for advise
and suggestions on improving these images, as well as all of the code for the
code-server which was borrowed from his [madiator-docker-runpod](
https://github.com/kodxana/madiator-docker-runpod) GitHub repository.

## Community and Contributing

Pull requests and issues on [GitHub](https://github.com/ashleykleynhans/runpod-base-images)
are welcome. Bug fixes and new features are encouraged.

## Appreciate my work?

<a href="https://www.buymeacoffee.com/ashleyk" target="_blank"><img src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png" alt="Buy Me A Coffee" style="height: 60px !important;width: 217px !important;" ></a>

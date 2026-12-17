# CHANGELOG

## 2026-12-17

- Added `py311-cu132-torch2160` target for Python 3.11 + CUDA 13.2 + torch 2.16.0.
- Added `py312-cu132-torch2160` target for Python 3.12 + CUDA 13.2 + torch 2.16.0.
- Added `py313-cu132-torch2160` target for Python 3.13 + CUDA 13.2 + torch 2.16.0.
- Added `py314-cu132-torch2160` target for Python 3.14 + CUDA 13.2 + torch 2.16.0.
- Added `py315-cu132-torch2160` target for Python 3.15 + CUDA 13.2 + torch 2.16.0.
- Updated default build group to CUDA 13.2 torch 2.16.0.
- Bumped release to 2.7.2.

## 2026-12-15

- Install Node.js 22 LTS from the NodeSource repository. The Ubuntu 22.04
  repositories only ship Node.js 12, and npm now comes bundled with nodejs.
- Bump runpodctl to version v3.2.0.
- Pin croc to v11.7.3 instead of resolving the latest release through the
  GitHub API, which gets rate limited with HTTP 403 on shared CI runners.

## 2026-10-28

- Added `py311-cu132-torch2150` target for Python 3.11 + CUDA 13.2 + torch 2.15.0.
- Added `py312-cu132-torch2150` target for Python 3.12 + CUDA 13.2 + torch 2.15.0.
- Added `py313-cu132-torch2150` target for Python 3.13 + CUDA 13.2 + torch 2.15.0.
- Added `py314-cu132-torch2150` target for Python 3.14 + CUDA 13.2 + torch 2.15.0.
- Added `py315-cu132-torch2150` target for Python 3.15 + CUDA 13.2 + torch 2.15.0.
- Updated default build group to CUDA 13.2 torch 2.15.0.
- Bump runpodctl to version v3.0.1.

## 2026-10-01

- Added `py311-cu130-torch2141` target for Python 3.11 + CUDA 13.0 + torch 2.14.1.
- Added `py312-cu130-torch2141` target for Python 3.12 + CUDA 13.0 + torch 2.14.1.
- Added `py313-cu130-torch2141` target for Python 3.13 + CUDA 13.0 + torch 2.14.1.
- Added `py314-cu130-torch2141` target for Python 3.14 + CUDA 13.0 + torch 2.14.1.
- Updated default build group to CUDA 13.0 torch 2.14.1.
- Bumped actions/checkout from v4 to v7.

## 2026-08-03

- Fixed SSH authorized_keys permissions: replaced recursive `chmod 700 -R` on `~/.ssh`
  with `chmod 700` on the directory and `chmod 600` on the authorized_keys file.
  The execute bit on authorized_keys caused sshd to reject the key.
- Removed ookla speedtest which returns HTTP 402 (Payment required).

## 2026-07-29

- Added `py311-cu129-torch2130` target for Python 3.11 + CUDA 12.9 + torch 2.13.0.
- Added `py312-cu129-torch2130` target for Python 3.12 + CUDA 12.9 + torch 2.13.0.
- Added `py313-cu129-torch2130` target for Python 3.13 + CUDA 12.9 + torch 2.13.0.
- Updated default build group to CUDA 12.9 torch 2.13.0.
- Bumped docker/setup-buildx-action from v3 to v4.
- Bumped docker/login-action from v3 to v4.
- Bumped docker/bake-action from v6 to v7.
- Added SBOM and build provenance attestation to CI workflow.

## 2026-06-18

- Added `py311-cu129-torch2121` target for Python 3.11 + CUDA 12.9 + torch 2.12.1.
- Added `py312-cu129-torch2121` target for Python 3.12 + CUDA 12.9 + torch 2.12.1.
- Added `py313-cu129-torch2121` target for Python 3.13 + CUDA 12.9 + torch 2.12.1.
- Bump runpodctl to version v2.5.0.

## 2026-03-25

- Bump runpodctl to version v2.1.9.
- Bump runpodctl to version v2.1.8.

## 2026-03-23

- Added `py311-cu128-torch2110` target for Python 3.11 + CUDA 12.8 + torch 2.11.0.
- Added `py312-cu128-torch2110` target for Python 3.12 + CUDA 12.8 + torch 2.11.0.
- Added `py313-cu128-torch2110` target for Python 3.13 + CUDA 12.8 + torch 2.11.0.

## 2026-03-21

- Bump runpodctl to version v2.1.7.

## 2026-03-08

- Added `py313-cu128-torch291` target for Python 3.13 + CUDA 12.8 + torch 2.9.1.
- Added `py313-cu128-torch2100` target for Python 3.13 + CUDA 12.8 + torch 2.10.0.

## 2026-02-24

- Bump runpodctl to version v2.0.0.

## 2026-01-22

- Added `py311-cu128-torch2100` target for Python 3.11 + CUDA 12.8 + torch 2.10.0.
- Added `py312-cu128-torch2100` target for Python 3.12 + CUDA 12.8 + torch 2.10.0.

## 2025-12-10

- Removed xformers from torch 2.9.1 images.

## 2025-12-03

- Revert xformers to version 0.0.33.post1 in torch 2.9.1 images.

## 2025-12-03

- Set torch 2.9.1 images as the default for CUDA 12.8.
- Bump xformers for torch 2.9.1 images to version 0.0.33.post2.

## 2025-11-22

- Bump xformers to 0.0.33.post1 in torch 2.9.1 images, bump runpodctl to version v1.14.14.

## 2025-11-13

- Added `py311-cu128-torch291` target for Python 3.11 + CUDA 12.8 + torch 2.9.1.
- Added `py312-cu128-torch291` target for Python 3.12 + CUDA 12.8 + torch 2.9.1.
- Removed `py311-cu128-torch290` target for Python 3.11 + CUDA 12.8 + torch 2.9.0.
- Removed `py312-cu128-torch290` target for Python 3.12 + CUDA 12.8 + torch 2.9.0.

## 2025-10-17

- Added `py311-cu128-torch290` target for Python 3.11 + CUDA 12.8 + torch 2.9.0.
- Added `py312-cu128-torch290` target for Python 3.12 + CUDA 12.8 + torch 2.9.0.

## 2025-10-14

- Fixed bug in `fix_venv.sh` script when updating binaries and `__pycache__` directories were present.

## 2025-10-08

- Fixed bug in `fix_venv.sh` script that caused it to fail when the venv did not contain double quotes.

## 2025-07-13

- Added `py311-cu128-torch280` target for Python 3.11 + CUDA 12.8 + torch 2.8.0.
- Added `py312-cu128-torch280` target for Python 3.12 + CUDA 12.8 + torch 2.8.0.

## 2025-07-08

- Added `py311-cu128-torch271` target for Python 3.11 + CUDA 12.8 + torch 2.7.1.
- Added `py312-cu128-torch271` target for Python 3.12 + CUDA 12.8 + torch 2.7.1.
- Removed "py310-cu121-torch240" target.
- Removed "py310-cu121-torch251" target.
- Removed "py310-cu124-torch250" target.
- Removed "py310-cu124-torch260" target.
- Removed "py311-cu121-torch222" target.
- Removed "py311-cu121-torch231" target.
- Removed "py311-cu121-torch240" target.
- Removed "py311-cu121-torch251" target.
- Removed "py311-cu124-torch260" target.
- Removed "py311-cu128-torch270" target.
- Removed "py311-cu128-torch271" target.
- Removed "py312-cu121-torch251" target.

## 2025-05-20

- Added support for Python 3.11 to fix_venv.sh script.

## 2025-05-19

- Added `py311-cu128-torch270` target for Python 3.11 + CUDA 12.8 + torch 2.7.0.

## 2025-05-14

- Added `py310-cu124-torch250` target for Python 3.10 + CUDA 12.4 + torch 2.5.0.

## 2025-05-12

- Added `py310-cu124-torch260` target for Python 3.10 + CUDA 12.4 + torch 2.6.0.
- Added `py311-cu124-torch260` target for Python 3.11 + CUDA 12.4 + torch 2.6.0.

## 2025-04-30

- Added `py312-cu124-torch260` target for Python 3.12 + CUDA 12.4 + torch 2.6.0.
- Added `py312-cu128-torch270` target for Python 3.12 + CUDA 12.8 + torch 2.7.0.

## 2025-04-22

- Updated `fix_venv.sh` script to support Python 3.12.

## 2025-03-31

- Added `py312-cu121-torch251` target for Python 3.12 + CUDA 12.1 + torch 2.5.1.

## 2024-07-31

- Added `cpio` Ubuntu package.
- Improved container logs.

## 2024-07-30

- Added `lz4` and `zstd` Ubuntu packages.

## 2024-07-29

- Added `parallel`, `pv`, `sysstat`, `pigz`, `jq` Ubuntu packages.

## 2024-07-28

- Added `--enable-proposed-api` to code-server arguments so that the
  terminal clipboard can function correctly.

## 2024-07-25

- Bumped xformers 0.0.27.post1 to xformers 0.0.27.post2.

## 2024-07-25

- Added `py311-cu121-torch240` target for Python 3.11 + CUDA 12.1 + torch 2.4.0.
- Added `py310-cu121-torch240` target for Python 3.10 + CUDA 12.1 + torch 2.4.0.

## 2024-07-14

- Added support for multiple Python versions.
- Renamed targets to include Python version.
- Added `py311-cu121-torch231` target for Python 3.11 + CUDA 12.1 + torch 2.3.1.
- Added `py311-cu121-torch222` target for Python 3.11 + CUDA 12.1 + torch 2.2.2.
- Removed `py310-cu121-torch221` target.
- Removed `py310-cu121-torch230` target.

## 2024-07-13

- Removed `cu118-torch200` target.
- Removed `cu118-torch212` target.
- Removed `cu118-torch222` target.
- Removed `cu118-torch230` target.

## 2024-07-10

- Added `cu121-torch231` target for CUDA 12.1 + torch 2.3.1.

## 2024-07-01

- Added `cu121-torch212` target for CUDA 12.1 + torch 2.1.2.
- Added code-server.
- Disabled CUDA and Pytorch tests.

## 2024-06-20

- Added `cu121-torch222` target for CUDA 12.1 + torch 2.2.2.

## 2024-06-15

- Added Pytorch test on container startup.

## 2024-06-14

- Added CUDA version checker to the container start script.

## 2024-05-20

- Added `cu121-torch230` target for CUDA 12.1 + torch 2.3.0.

## 2024-05-08

- Moved installation of apps into build/apps.sh.
- Moved installation of apt packages into build/packages.sh.
- Added `cu118-torch200` target for CUDA 11.8 + torch 2.0.0.

## 2024-05-06

- Added `cu118-torch230` target for CUDA 11.8 + torch 2.3.0.
- Added cron service.

## 2024-04-15

- Added aria2.
- Allow different registry.
- Fix naming conflict.

## 2024-04-12

- Update rclone.

## 2024-04-10

- Created the repo.

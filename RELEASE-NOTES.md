# Strata 0.2.13 dsworkstation.2

Release date: 2026-12-16  
Base: upstream Strata `v0.2.13`  
Engine: `0.1.59.1` (udmixed1, Windows x86_64 CUDA 13, `sm_86`)  
Status: unofficial fork  
Full history: [CHANGELOG.md](CHANGELOG.md)

## Changes in this release

- Added DeepSeek-V4.1-Flash-1214 support for the Unsloth UD-IQ1_S, UD-IQ1_M, UD-IQ2_XXS, UD-Q2_K_XL, UD-IQ3_XXS, UD-IQ3_S, UD-Q3_K_XL and UD-Q4_K_XL weight sets.
- Added DeepSeek-V4.1-Flash-1017 support for the Unsloth UD-IQ2_XXS and UD-Q2_K_XL weight sets.
- DeepSeek engine/model handling uses the engine-dsv41 installation path and accepts either a main Strata engine or a DeepSeek engine for model loading.
- The model version menu orders DeepSeek versions as 1214 UD, 1017 UD, then 1017 ISTA; each group is sorted by download size, with downloaded versions kept first.
- Corrected the 1017 UD-IQ3_XXS Engram table size to the Q6_K table.
- Added the 1214 Q8_0 DSpark pin and model-specific DSpark selection.
- Local engine-file installation accepts the unsigned engine package while still checking file hashes.
- Updated the fork README and version history.

This build includes the client and engine-routing changes first released in dsworkstation.1.

## Assets

GitHub release assets are limited to these two files:

```text
Strata-0.2.13-dsworkstation.2-windows-x64-setup.exe
Strata-0.2.13-dsworkstation.1-engine-0.1.59.1-windows-x86_64-cuda-cuda13.zip
```

SHA-256:

```text
C2357FCE6FBEF4071D5FB37BCCDFE27B128A2DCE6BB631CA19264BD6F96D8717  Strata-0.2.13-dsworkstation.2-windows-x64-setup.exe
EC133767E232EBD7C54912B7B837248E6D6832BA1071BCBA43308F74CA640B90  Strata-0.2.13-dsworkstation.1-engine-0.1.59.1-windows-x86_64-cuda-cuda13.zip
```

The engine package is unchanged from dsworkstation.1 and therefore keeps its original filename. No source ZIP, minimal patch or checksum file is included as a release asset.

## Installation

1. Run `Strata-0.2.13-dsworkstation.2-windows-x64-setup.exe`.
2. If the engine is not installed, install `Strata-0.2.13-dsworkstation.1-engine-0.1.59.1-windows-x86_64-cuda-cuda13.zip` through Settings → Engine.
3. Start Strata and select the DeepSeek-V4.1-Flash 1017 or 1214 model and quantization to download or load.
4. Obtain model weights from their publishers and comply with their licences. Model weights are not redistributed in this release.

## Validation

- Test workstation: Windows 10.0.19045, 4 × NVIDIA GeForce RTX 3080 20 GB, 256 GB RAM, CUDA 13.
- Manual loading of the added 1017 and 1214 UD weight sets was checked on the test workstation, along with the DeepSeek version menu order.
- Earlier 1017 UD-IQ3_XXS, UD-IQ3_S and UD-Q3_K_XL benchmark results are recorded in the README.
- 1214 compatibility with the current engine was confirmed before this release.

## Known limitations

- The Windows installer and engine package are unsigned; Windows SmartScreen may warn.
- The standalone engine package declares only `sm_86`; other compute capabilities have not been validated.
- Automatic updates are not disabled in this build; an upstream update may replace fork behaviour. This is planned for a later revision.
- The engine ZIP contains NVIDIA cuBLAS runtime DLLs. The redistribution basis is documented in the README under the NVIDIA CUDA EULA.

## Licence and attribution

Upstream Strata is licensed under the MIT licence; see [LICENSE](LICENSE). Keep the upstream copyright and licence notices. Third-party components and model licences are described in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

This is an unofficial fork. NVIDIA does not sponsor or endorse it. Do not submit these changes as an upstream pull request without first agreeing on scope with the upstream maintainers.

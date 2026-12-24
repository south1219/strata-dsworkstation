# strata-dsworkstation

> **Unofficial fork.** This is not the official Strata project. The upstream README is preserved as [readme_upstream/README-en.md](readme_upstream/README-en.md); upstream code and documentation are credited under the MIT licence in [LICENSE](LICENSE).

[简体中文](README-FORK.zh-CN.md)

**Latest release:** [github.com/south1219/strata-dsworkstation/releases/latest](https://github.com/south1219/strata-dsworkstation/releases/latest)

`strata-dsworkstation` is based on the official Strata 0.2.13 client and the 0.1.59 engine. It adds support for multiple quantized weight files of the DeepSeek V4.1 Flash 1214 and 1017 models. It is aimed mainly at users with NVIDIA Ampere (30-series) GPUs and 256 GB or more of RAM plus VRAM who need to run higher-precision quantized weights in a CPU+GPU mixed deployment.

## Why this fork is needed

After version 0.2.13 (engine 0.1.59), official Strata once stopped supporting the DeepSeek V4.1 Flash model. Although supports of the newly released DeepSeek V4.1 Flash 1214 model are add back to official Strata after version 0.2.39, the official client and engine is unable to support Unsloth Q3 and higher quants directly. This fork rewrites the engine code and adds support for Unsloth Q3/Q4 quants and enable them to run on a CPU+GPU mixed deployment. In addition to the quants already supported by the official release, this fork now supports a range of Unsloth Q1/Q2/Q3/Q4 quantss for the DeepSeek V4.1 Flash 1214 and 1017 models.

## Contents

This fork provides a compiled full client installer containing:

- [Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe](https://github.com/south1219/strata-dsworkstation/releases/latest/download/Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe): the client installer, containing host, control, node and harness.
- [Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip](https://github.com/south1219/strata-dsworkstation/releases/latest/download/Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip): the engine package, containing the engine components for running multiple quantization versions of DeepSeek V4.1 Flash.

## Installation

- Run `Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe`.
- Install `Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip` through **Settings → Engine → Import engine package…**, or place the folder in the Strata component engine directory.
- Start Strata and select the 0.1.59.4 engine for DeepSeek models.

### Supported models


DeepSeek-V4.1-Flash 1214 Unsloth quantized:
- 1214-UD-IQ1_S
- 1214-UD-IQ1_M
- 1214-UD-IQ2_XXS
- 1214-UD-Q2_K_XL
- 1214-UD-IQ3_XXS
- 1214-UD-IQ3_S
- 1214-UD-Q3_K_XL
- 1214-UD-Q4_K_XL

DeepSeek-V4.1-Flash 1017 Unsloth quantized:
- UD-IQ1_S
- UD-IQ1_M
- UD-IQ2_XXS
- UD-Q2_K_XL
- UD-IQ3_XXS
- UD-IQ3_S
- UD-Q3_K_XL
- UD-Q4_K_XL

DeepSeek-V4.1-Flash 1017 ISTA-Lab quantized:
- ISTA-DAS-Coder
- ISTA-DAS-1.75bpw
- ISTA-DAS-2.00bpw
- ISTA-DAS-2.25bpw

Download the weights from the model publishers (Hugging Face, ModelScope or a mirror) and comply with their licences. The release does not redistribute model weights. Once the engine and Control files are in place, the supported model weight sets can be downloaded, packed and loaded in the client.

## Building from source

### Host

```text
cd apps/host
npm run typecheck
npm run build
```

### Desktop installer

This needs Node 24, Rust, MSVC build tools and Tauri CLI 2.x.

```text
cd apps/desktop
npm run build:ui
node node_modules/@tauri-apps/cli/tauri.js build --bundles nsis
```

This test build used Tauri CLI 2.12.3, Rust 1.100.1 and NSIS 3.13.

The installer build needs the Tauri resources under `apps/desktop/src-tauri/resources`: the pinned Node runtime, the Control bundle and Harness. These are build inputs, not source. In this test build, Node, Control and Harness came from the installed client; the application shell and Host were built from this source tree. For a completely clean release build, stage these resources from source/CI again.

### Control

```text
python -m compileall strata_control
```

### Engine

The engine source is in `src/`, `include/`, `cmake/` and `third_party/`. Build it with the same CUDA/Visual Studio toolchain as upstream. The tested binary is the Windows x86_64 CUDA 13 `strata-dsv41` engine.

Generate the standalone component ZIP with:

```text
python packaging/package_engine.py --src <engine-folder> ^
  --backend cuda --version 0.1.59.4 --platform windows-x86_64 ^
  --arch sm_86 --min-driver nvidia=580.65 --variant cuda13 ^
  --build-id udmixed2 --entrypoint strata-dsv41.exe --out <out-dir>
python packaging/package_engine.py --verify <package-folder>
```

## Testing

This release has been tested with the 1214 UD-Q3_K_XL quants. In the test result, the latest version of engine shows significant advantages against the former versions.

- Test computer: i9-10980XE / 256 GB DDR4 2133 MHz / NVIDIA GeForce RTX 3080 20 GB × 4 (PCI Express 3.0 x8).

|Model|Engine ver.|Decode tps|
|---|---|---|
|1214-UD-Q3_K_XL|0.1.59.3|15.0tps|
|1214-UD-Q3_K_XL|0.1.59.2|9.7tps|

## Hardware compatibility

- CPUs with AVX2 (Intel Core 4th generation, Intel Xeon E5 v3, AMD Zen 1 and later). Atom, Pentium and Celeron processors may not be supported.
- NVIDIA 30-series (Ampere, sm_86) GPUs. NVIDIA 40-series (Ada Lovelace, sm_89) GPUs are theoretically supported but have not yet been tested.

## Known limitations

- The standalone engine package declares only `sm_86`; it is not a universal CUDA build. Machines with other compute capabilities may have compatibility issues.
- The standalone engine package is unsigned, and the client's engine signature verification has been disabled.
- The Windows installer is unsigned and may trigger a SmartScreen warning.

## Licence and attribution

Upstream Strata uses the MIT licence; see [LICENSE](LICENSE). Keep the upstream copyright and licence notices. Third-party components and model licences are described in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

The Windows engine package contains NVIDIA cuBLAS runtime DLLs (`cublas64_13.dll` and `cublasLt64_13.dll`). They are redistributed under the [NVIDIA CUDA Toolkit End User License Agreement](https://docs.nvidia.com/cuda/eula/index.html): section [1.1.1](https://docs.nvidia.com/cuda/eula/index.html#license-grant) grants distribution of the portions identified as distributable, and section [1.1.2](https://docs.nvidia.com/cuda/eula/index.html#distribution-requirements) sets the distribution requirements. The CUDA Supplement's [Attachment A](https://docs.nvidia.com/cuda/eula/index.html#attachment-a) lists the Windows CUDA BLAS Library files (`cublas.dll` and `cublasLt.dll`, including version-specific variants) as distributable with an application. These DLLs are included only as runtime components of the Strata engine, not as a standalone product. NVIDIA does not sponsor or endorse this fork.

This repository is an unofficial fork release, not an upstream pull request. Do not submit these changes as an upstream PR without first agreeing on scope with the upstream maintainers.

## Version history

See [CHANGELOG.md](CHANGELOG.md) for the full history, and [RELEASE-NOTES.md](RELEASE-NOTES.md) for the current release notes and asset SHA-256 hashes.

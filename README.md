# strata-dsworkstation

> **Unofficial fork.** This is not the official Strata project. The upstream README is preserved as [README-UPSTREAM.md](README-UPSTREAM.md); upstream code and documentation are credited under the MIT licence in [LICENSE](LICENSE).

[简体中文](README-FORK.zh-CN.md)

`strata-dsworkstation`, based on the official Strata 0.2.13 client and the 0.1.59 engine, adds support for Unsloth Q3 (IQ3-XXS, IQ3-S, Q3-K-XL) and Q4 (Q4-K-XL) quantized weight files of the deepseek v4.1 flash model. It is mainly aimed at users with Nvidia Ampere (30-series) GPUs, 256GB or above RAM + VRAM, who need to run higher-precision quantized weights in a CPU+GPU mixed deployment.

## Why this fork is needed

The support for deepseek v4.1 flash models of official Strata ends after version 0.2.13 (engine 0.1.59). The last supported weight quantization levels were Unsloth and ISTA Q1 and Q2; the official 0.1.59 engine cannot directly support Q3 and higher quantization levels. This fork rewrote the engine code and added support for Unsloth Q3/Q4 quantization weight files, so that they can run in a GPU+CPU mixed deployment. In addition to the existing official support, the newly supported quantization levels are:

- `UD-Q4_K_XL`
- `UD-Q3_K_XL`
- `UD-IQ3_S`
- `UD-IQ3_XXS`

## Contents and installation

This fork provides a compiled complete client installer. The installer contains:

- `Strata-0.2.13-dsworkstation.1-windows-x64-setup.exe`: the client installer, containing host, control, node and harness.
- `Strata-0.2.13-dsworkstation.1-engine-0.1.59.1-windows-x86_64-cuda-cuda13.zip`: the engine package, containing the engine components for running multiple quantization versions of Deepseek v4.1 flash.

Installation:

- Run `Strata-0.2.13-dsworkstation.1-windows-x64-setup.exe`.
- Install `Strata-0.2.13-dsworkstation.1-engine-0.1.59.1-windows-x86_64-cuda-cuda13.zip` through the client's engine-file installation flow, or place the folder in the Strata component engine directory.
- Start Strata and select the 0.1.59.1 engine for DeepSeek models.

### Models

Download the weights from the model publishers (huggingface, modelscope, or a mirror) and comply with their licenses. The Release does not redistribute model weights. Once the engine and Control files are in place, the supported model weight sets can be downloaded, packed and loaded in the client.

## Building from source

### Host

```text
cd apps/host
npm run typecheck
npm run build
```

### Desktop installer

Requires Node 24, Rust, the MSVC build tools and Tauri CLI 2.x.

```text
cd apps/desktop
npm run build:ui
node node_modules/@tauri-apps/cli/tauri.js build --bundles nsis
```

This test used Tauri CLI 2.12.3, Rust 1.100.1 and NSIS 3.13.

The installer build needs the Tauri resources under `apps/desktop/src-tauri/resources`: the pinned Node runtime, the Control bundle and Harness. These are build inputs, not source. In this test build, Node, Control and Harness came from the installed client; the application shell and Host were built from this source tree. For a completely clean release build, stage these resources from source/CI again.

### Control

```text
python -m compileall strata_control
```

### Engine

The engine source is in `src/`, `include/`, `cmake/` and `third_party/`. Build it with the same CUDA/Visual Studio toolchain as upstream. The tested binary is the Windows x86_64 CUDA 13 `strata-dsv41` engine.

The standalone component ZIP was generated with the following commands:

```text
python packaging/package_engine.py --src <engine-folder> ^
  --backend cuda --version 0.1.59.1 --platform windows-x86_64 ^
  --arch sm_86 --min-driver nvidia=580.65 --variant cuda13 ^
  --build-id udmixed1 --entrypoint strata-dsv41.exe --out <out-dir>
python packaging/package_engine.py --verify <package-folder>
```

## Testing

This release has been tested with Unsloth UD-IQ3_XXS/IQ3-S/Q3-K-XL quantized weight files.

- Test computer: i9-10980XE/256MB DDR4 2133MHz/Nvidia Geforce RTX 3080 20GB * 4 (PCI Express 3.0 x8 interface)

|Model|Prefill|Decode|First-token latency inside engine|
|---|---|---|---|
|UD-IQ3_XXS|15.3tps|6.5tps|5.10s|
|UD-IQ3_S|15.4tps|6.3tps|5.06s|
|UD-Q3_K_XL|16.4tps|7.3tps|4.76s|

## Hardware compatibility

- Processors supporting AVX2 (Intel Core 4th gen, Intel Xeon E5 v3, AMD ZEN 1st gen and above); Atom/Pentium/Celeron may not supported.
- Nvidia 30-series (Ampere, sm_86) GPUs. Nvidia 40-series (Ada Lovelace, sm_89) GPUs are theoretically supported but have not yet tested.

## Known limitations

- The standalone engine package declares only `sm_86`; it is not a universal CUDA build. Machines with other compute capabilities may have compatibility issues.
- The standalone engine package is unsigned, and the engine signature verification of cliient is removed.
- The Windows installer is unsigned and may trigger a SmartScreen warning.

## Licence and attribution

Upstream Strata uses the MIT licence; see [LICENSE](LICENSE). Keep the upstream copyright and licence notices. Third-party components and model licences are described in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

The Windows engine package contains NVIDIA cuBLAS runtime DLLs (`cublas64_13.dll` and `cublasLt64_13.dll`). They are redistributed under the [NVIDIA CUDA Toolkit End User License Agreement](https://docs.nvidia.com/cuda/eula/index.html): section [1.1.1](https://docs.nvidia.com/cuda/eula/index.html#license-grant) grants distribution of the portions identified as distributable, and section [1.1.2](https://docs.nvidia.com/cuda/eula/index.html#distribution-requirements) sets the distribution requirements. The CUDA Supplement's [Attachment A](https://docs.nvidia.com/cuda/eula/index.html#attachment-a) lists the Windows CUDA BLAS Library files (`cublas.dll` and `cublasLt.dll`, including version-specific variants) as distributable with an application. These DLLs are included only as runtime components of the Strata engine, not as a standalone product. NVIDIA does not sponsor or endorse this fork.

This repository is an unofficial fork release, not an upstream pull request. Do not submit these changes as an upstream PR without first agreeing on scope with the upstream maintainers.

# strata-dsworkstation

> **非官方 fork。** 本仓库不是 Strata 官方项目。官方 README 保留在 [readme_upstream/README-en.md](readme_upstream/README-en.md)；上游代码和文档依据 [LICENSE](LICENSE) 中的 MIT 许可证保留归属。

[English](README.md)

**最新 Release：** [github.com/south1219/strata-dsworkstation/releases/latest](https://github.com/south1219/strata-dsworkstation/releases/latest)

`strata-dsworkstation`在Strata官方0.2.13版本客户端与0.1.59版本引擎的基础上，添加了对deepseek v4.1 flash模型1214与1017版本多种量化精度权重支持。它主要面向使用Nvidia Ampere（30系）显卡、具有256GB以上内存+显存、且需要以CPU+GPU混合部署的方式运行更高量化精度权重的用户。

## 为什么需要这个 fork

Strata官方在0.2.13版本（0.1.59版本引擎）后一度停止了对deepseek v4.1 flash模型的支持。虽然在0.2.39当中加入了对新发布deepseek v4.1 flash 1214模型，但目前官方版本仍然仅支持ISTA Q1/Q2的几种低精度权重类型，无法支持Unsloth Q3及以上的更高量化精度。本fork重写了引擎代码、针对Unsloth Q3/Q4级别的量化精度权重文件添加了支持，并优化了多显卡并行方面的性能，使之能够以GPU+CPU的混合部署方式运行。目前本fork已经对deepseek v4.1 flash 1214/1017模型，提供unsloth Q1/Q2/Q3/Q4等级的多种量化规格支持。

## 包含的内容

本fork提供编译的完整客户端安装包，包含：

- [Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe](https://github.com/south1219/strata-dsworkstation/releases/latest/download/Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe)：客户端安装包，包含host、control、node、harness。
- [Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip](https://github.com/south1219/strata-dsworkstation/releases/latest/download/Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip)：引擎包，包含用于运行Deepseek v4.1 flash多种量化版本的引擎组件。

## 安装方式

- 运行 `Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe`。
- 通过客户端的 **Settings → Engine → Import engine package…** 安装 `Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip`，或把该文件夹放到 Strata 组件引擎目录下。
- 启动 Strata，为 DeepSeek 模型选择 0.1.59.4 引擎。

### 支持的模型版本

DeepSeek-V4.1-Flash 1214 Unsloth 量化版本:
- 1214-UD-IQ1_S
- 1214-UD-IQ1_M
- 1214-UD-IQ2_XXS
- 1214-UD-Q2_K_XL
- 1214-UD-IQ3_XXS
- 1214-UD-IQ3_S
- 1214-UD-Q3_K_XL
- 1214-UD-Q4_K_XL

DeepSeek-V4.1-Flash 1017 Unsloth 量化版本:
- UD-IQ1_S
- UD-IQ1_M
- UD-IQ2_XXS
- UD-Q2_K_XL
- UD-IQ3_XXS
- UD-IQ3_S
- UD-Q3_K_XL
- UD-Q4_K_XL

DeepSeek-V4.1-Flash 1017 ISTA-Lab 量化版本:
- ISTA-DAS-Coder
- ISTA-DAS-1.75bpw
- ISTA-DAS-2.00bpw
- ISTA-DAS-2.25bpw

请从模型发布方（huggingface、modelscope、或镜像站）下载权重并遵守其许可证。Release 不重新分发模型权重。引擎和Control文件就位后，可在客户端当中下载、打包和加载受支持的模型权重集合。

## 从源码构建

### Host

```text
cd apps/host
npm run typecheck
npm run build
```

### 桌面安装器

需要 Node 24、Rust、MSVC 构建工具和 Tauri CLI 2.x。

```text
cd apps/desktop
npm run build:ui
node node_modules/@tauri-apps/cli/tauri.js build --bundles nsis
```

本次测试使用 Tauri CLI 2.12.3、Rust 1.100.1 和 NSIS 3.13。

安装器构建需要 `apps/desktop/src-tauri/resources` 下的 Tauri 资源：固定版本 Node 运行时、Control bundle 和 Harness。这些是构建输入，不是源码。本次测试构建中的 Node、Control 和 Harness 来自已安装客户端；应用外壳和 Host 是从本源码树构建的。若要做完全干净的发布构建，应从源码/CI 重新 stage 这些资源。

### Control

```text
python -m compileall strata_control
```

### 引擎

引擎源码位于 `src/`、`include/`、`cmake/` 和 `third_party/`。请使用与上游相同的 CUDA/Visual Studio 工具链构建。本次测试的二进制是 Windows x86_64 CUDA 13 的 `strata-dsv41` 引擎。

独立组件 ZIP 使用以下命令生成：

```text
python packaging/package_engine.py --src <engine-folder> ^
  --backend cuda --version 0.1.59.4 --platform windows-x86_64 ^
  --arch sm_86 --min-driver nvidia=580.65 --variant cuda13 ^
  --build-id udmixed2 --entrypoint strata-dsv41.exe --out <out-dir>
python packaging/package_engine.py --verify <package-folder>
```

## 测试

该release对于1214模型的Q3-K-XL量化等级权重文件的运行已进行过测试。在测试中，最新版本的引擎表现出较之旧版而言更快的生成速度。

- 测试电脑配置为：i9-10980XE/256GB DDR4 2133MHz/Nvidia Geforce RTX 3080 20GB * 4（PCI Express 3.0 x8接口）

|模型|引擎版本|解码速度|
|---|---|---|
|1214-UD-Q3_K_XL|0.1.59.3|15.0tps|
|1214-UD-Q3_K_XL|0.1.59.2|9.7tps|

## 硬件兼容性

- 支持AVX2的处理器（英特尔酷睿4代、英特尔至强E5 v3、AMD ZEN 1代及以上），凌动/奔腾/赛扬等可能不支持。
- 30系（Ampere，sm_86）显卡。40系（Ada Lovelace, sm_89）显卡理论支持，但尚未进行实际测试。

## 已知限制

- 独立引擎包只声明 `sm_86`，不是通用 CUDA 构建；其他计算能力的机器可能存在兼容性问题。
- 独立引擎包未签名，且客户端取消了对引擎包签名方面的验证。
- Windows 安装器未签名，可能触发SmartScreen警告。

## 许可证与归属

上游 Strata 使用 MIT 许可证；参见 [LICENSE](LICENSE)。请保留上游版权和许可证声明。第三方组件和模型许可证见 [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md)。

Windows 引擎包包含 NVIDIA cuBLAS 运行时 DLL（`cublas64_13.dll` 和 `cublasLt64_13.dll`）。这些文件依据 [NVIDIA CUDA Toolkit 最终用户许可协议](https://docs.nvidia.com/cuda/eula/index.html)分发：第 [1.1.1 条](https://docs.nvidia.com/cuda/eula/index.html#license-grant)授予分发协议中被标识为可分发的部分的权利，第 [1.1.2 条](https://docs.nvidia.com/cuda/eula/index.html#distribution-requirements)规定分发要求；CUDA Supplement 的 [Attachment A](https://docs.nvidia.com/cuda/eula/index.html#attachment-a) 将 Windows CUDA BLAS Library 的 `cublas.dll` 和 `cublasLt.dll`（包括带版本号的变体）列为可随应用分发的文件。这些 DLL 仅作为 Strata 引擎的运行时组件包含，不作为独立产品分发。NVIDIA 未赞助或背书本 fork。

本仓库是非官方fork发布，不是上游pull request。若没有先与上游维护者就范围达成一致，不要把这些改动提交为上游PR。

## 版本更新记录

完整历史见 [CHANGELOG.md](CHANGELOG.md)，当前版本的发布说明和资产 SHA-256 见 [RELEASE-NOTES.md](RELEASE-NOTES.md)。

# Third-party notices

`strata-dsworkstation` is an unofficial fork of Strata. The upstream
`LICENSE` is kept in [LICENSE](LICENSE). This file summarizes the third-party
components that are present in the source tree and the release artifacts.

## Strata

Strata is MIT-licensed:

```text
MIT License
Copyright (c) 2026 Niko1221 and the Strata contributors
```

The original upstream repository is:

<https://github.com/Niko1221/Strata>

## Source-tree components

The following components are kept under `third_party/`, with their own
licences and notices:

| Directory | Component | Licence |
|---|---|---|
| `third_party/antirez-ds4` | ds4.c / DeepSeek inference work | MIT |
| `third_party/ggml` | ggml | MIT |
| `third_party/libstrix` | libstrix (asf0), workgroup barrier idea | MIT |
| `third_party/project-maya` | Project Maya contributors | MIT |
| `third_party/sfnx` | John Fink / sfnx | MIT |
| `third_party/strata-ggml` | Strata's ggml fork | MIT |

Keep the `LICENSE`, `NOTICE.md` and other attribution files in those
directories when redistributing source or binaries. Do not remove copyright
headers from source files.

## DeepSeek and Unsloth model weights

This repository does **not** contain DeepSeek-V4.1-Flash or Unsloth model
weights. The model files are downloaded separately by the user. Their use is
governed by the model publishers' licences and terms, not by the Strata MIT
licence.

## NVIDIA CUDA / cuBLAS runtime

A release bundle may contain CUDA runtime DLLs such as `cublas64_13.dll` and
`cublasLt64_13.dll` when they are copied from an engine bundle. Those files are
NVIDIA redistributables and are **not** covered by the Strata MIT licence.
Before publishing such a bundle, verify that the NVIDIA licence for the exact
runtime version permits redistribution in this form.

If redistribution is not permitted, publish the engine without those DLLs and
document that the user must obtain them from an official Strata installation or
from NVIDIA.

## Other system libraries

The Windows build links against system and GPU vendor libraries (CUDA, cuBLAS,
Windows system DLLs). Their own licences apply. This notice is not legal advice;
review the exact release contents before publishing.

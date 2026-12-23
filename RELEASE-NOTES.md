# Strata 0.2.13 dsworkstation.4

Release date: 2026-12-24  
Base: upstream Strata `v0.2.13`  
Engine: `0.1.59.3` (udmixed2, Windows x86_64 CUDA 13, `sm_86`)  
Status: unofficial fork  
Full history: [CHANGELOG.md](CHANGELOG.md)

## Changes in this release

- Engine 0.1.59.3 adds adapted whole-block uneven full tensor parallel for GGUF,
  automatic TP2/TP4/TP8 selection for 2/4/8 cards, the v1 hetero TP planner, and
  CPU-native chunked prefill enabled by default where its single-trunk-group
  conditions are legal.
- DSpark helper-only remains experimental and disabled by default.
- Client bugs fixed.
- The client passes through the new `--hetero-tp` and `--dspark-helper` options.
  The default prompt chunk size is unchanged pending client measurements.

## Assets

GitHub release assets are limited to these two files:

```text
Strata-0.2.13-dsworkstation.4-windows-x64-setup.exe
Strata-0.2.13-dsworkstation.4-engine-0.1.59.3-windows-x86_64-cuda-cuda13.zip
```

SHA-256:

```text
AF068569D57EACD9DC722EC2665BC1ADD613EE103D2037FB4B2C656FB45ECEAF  Strata-0.2.13-dsworkstation.4-windows-x64-setup.exe
640D459F5A8B30D95573B6A01E3BFFC44166BA9AB37D0C9A0B8D9370B75E64B8  Strata-0.2.13-dsworkstation.4-engine-0.1.59.3-windows-x86_64-cuda-cuda13.zip
```

The engine package is version `0.1.59.3` (`udmixed2`) and is shipped separately from
the Windows client installer. No source ZIP, minimal patch or checksum file is a
release asset.

## Installation

1. Run `Strata-0.2.13-dsworkstation.4-windows-x64-setup.exe`.
2. If the engine is not installed, install `Strata-0.2.13-dsworkstation.4-engine-0.1.59.3-windows-x86_64-cuda-cuda13.zip` through Settings → Engine.
3. Start Strata and select the DeepSeek-V4.1-Flash 1017 or 1214 model and quantization to download or load.
4. Obtain model weights from their publishers and comply with their licences. Model weights are not redistributed in this release.

## Known limitations

- The Windows installer and engine package are unsigned; Windows SmartScreen may warn.
- The standalone engine package declares only `sm_86`; other compute capabilities have not been validated.
- Automatic updates are not disabled in this build; an upstream update may replace fork behaviour. This is planned for a later revision.
- DSpark helper-only is experimental and disabled by default; enable it only with `DS4_DSPARK_HELPER_EXPERIMENTAL=1` and treat it as unsupported for production use.
- The engine ZIP contains NVIDIA cuBLAS runtime DLLs. The redistribution basis is documented in the README under the NVIDIA CUDA EULA.

## Licence and attribution

Upstream Strata is licensed under the MIT licence; see [LICENSE](LICENSE). Keep the upstream copyright and licence notices. Third-party components and model licences are described in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

This is an unofficial fork. NVIDIA does not sponsor or endorse it. Do not submit these changes as an upstream pull request without first agreeing on scope with the upstream maintainers.

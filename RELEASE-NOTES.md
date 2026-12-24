# Strata 0.2.13 dsworkstation.5

Release date: 2026-12-24  
Base: upstream Strata `v0.2.13`  
Engine: `0.1.59.4` (udmixed2, Windows x86_64 CUDA 13, `sm_86`)  
Status: unofficial fork  
Full history: [CHANGELOG.md](CHANGELOG.md)

## Changes in this release

- Engine `0.1.59.4`: RAM allocation optimized. To avoid RAM auto paging triggered, the engine now automatically limits the physical RAM usage for CPU experts storage.
- Client: engine `0.1.59.4` support added.
- A manual `import engine packages` entry added, and bug fixes.

## Assets

GitHub release assets are limited to these two files:

```text
Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe
Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip
```

SHA-256:

```text
036E76F1CD7D471F0F6AB992A2FF5CA67BA8171729B238EBEBCF4B01A423BB18  Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe
DC0F0F3D4DAE7073E55234E62B93AFBF2BBC477472FECA567CDEA57EA51DBC93  Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip
```

The engine package is version `0.1.59.4` (`udmixed2`) and is shipped separately from
the Windows client installer. No source ZIP, minimal patch or checksum file is a
release asset.

## Installation

1. Run `Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe`.
2. Install `Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip` through Settings → Engine → Import engine package…, or use the Terminal's engine-file flow.
3. Start Strata and select the DeepSeek-V4.1-Flash 1017 or 1214 model and quantization to download or load.
4. Obtain model weights from their publishers and comply with their licences. Model weights are not redistributed in this release.

## Known limitations

- The Windows installer and engine package are unsigned; Windows SmartScreen may warn.
- The standalone engine package declares only `sm_86`; other compute capabilities have not been validated.
- Automatic updates are not disabled in this build; an upstream update may replace fork behaviour. This is planned for a later revision.
- DSpark helper-only is experimental and disabled by default; enable it only with `DS4_DSPARK_HELPER_EXPERIMENTAL=1` and treat it as unsupported for production use.
- The new import button is English-only; other interface strings keep their existing translations.
- The engine ZIP contains NVIDIA cuBLAS runtime DLLs. The redistribution basis is documented in the README under the NVIDIA CUDA EULA.

## Licence and attribution

Upstream Strata is licensed under the MIT licence; see [LICENSE](LICENSE). Keep the upstream copyright and licence notices. Third-party components and model licences are described in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

This is an unofficial fork. NVIDIA does not sponsor or endorse it. Do not submit these changes as an upstream pull request without first agreeing on scope with the upstream maintainers.

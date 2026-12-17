# Strata 0.2.13 dsworkstation.3

Release date: 2026-12-18  
Base: upstream Strata `v0.2.13`  
Engine: `0.1.59.2` (udmixed2, Windows x86_64 CUDA 13, `sm_86`)  
Status: unofficial fork  
Full history: [CHANGELOG.md](CHANGELOG.md)

## Changes in this release

- Engine fixes, now the engine can correctly load and run engram shards with Q5_K, Q8_0, and BF16 quants.
- v0.1.59.2 engine support added.
- README files updated.

## Assets

GitHub release assets are limited to these two files:

```text
Strata-0.2.13-dsworkstation.3-windows-x64-setup.exe
Strata-0.2.13-dsworkstation.3-engine-0.1.59.2-windows-x86_64-cuda-cuda13.zip
```

SHA-256:

```text
35FBD38A3ECCD8CA363F74067A97AAA774A5A82BFB7702B60D6F2C77AAC311EB  Strata-0.2.13-dsworkstation.3-windows-x64-setup.exe
0B2820669542EC01D8F7003CBDDA007E1308D2251EC51C003F7D65338191B3C2  Strata-0.2.13-dsworkstation.3-engine-0.1.59.2-windows-x86_64-cuda-cuda13.zip
```

The engine package is version `0.1.59.2` (`udmixed2`), introduced in dsworkstation.3, and therefore uses the dsworkstation.3 engine filename. No source ZIP, minimal patch or checksum file is included as a release asset.

## Installation

1. Run `Strata-0.2.13-dsworkstation.3-windows-x64-setup.exe`.
2. If the engine is not installed, install `Strata-0.2.13-dsworkstation.3-engine-0.1.59.2-windows-x86_64-cuda-cuda13.zip` through Settings → Engine.
3. Start Strata and select the DeepSeek-V4.1-Flash 1017 or 1214 model and quantization to download or load.
4. Obtain model weights from their publishers and comply with their licences. Model weights are not redistributed in this release.

## Known limitations

- The Windows installer and engine package are unsigned; Windows SmartScreen may warn.
- The standalone engine package declares only `sm_86`; other compute capabilities have not been validated.
- Automatic updates are not disabled in this build; an upstream update may replace fork behaviour. This is planned for a later revision.
- The engine ZIP contains NVIDIA cuBLAS runtime DLLs. The redistribution basis is documented in the README under the NVIDIA CUDA EULA.

## Licence and attribution

Upstream Strata is licensed under the MIT licence; see [LICENSE](LICENSE). Keep the upstream copyright and licence notices. Third-party components and model licences are described in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md).

This is an unofficial fork. NVIDIA does not sponsor or endorse it. Do not submit these changes as an upstream pull request without first agreeing on scope with the upstream maintainers.

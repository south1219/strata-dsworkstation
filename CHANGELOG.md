# Changelog

All notable changes to `strata-dsworkstation` are recorded here.

The fork is based on upstream Strata `0.2.13` and uses engine `0.1.59.2`. The
fork release revision is shown in the heading; the internal application version
remains `0.2.13`.

## v0.2.13-dsworkstation.3 

### Changed

- Engine fixes, now the engine can correctly load and run engram shards with Q5_K, Q8_0, and BF16 quants.
- v0.1.59.2 engine support added.
- README files updated.

### Assets

- `Strata-0.2.13-dsworkstation.3-windows-x64-setup.exe`
- `Strata-0.2.13-dsworkstation.3-engine-0.1.59.2-windows-x86_64-cuda-cuda13.zip`

## v0.2.13-dsworkstation.2 

### Added

- Support for the DeepSeek-V4.1-Flash 1214 Unsloth quantized weight sets:
  - `1214-UD-IQ1_S`
  - `1214-UD-IQ1_M`
  - `1214-UD-IQ2_XXS`
  - `1214-UD-Q2_K_XL`
  - `1214-UD-IQ3_XXS`
  - `1214-UD-IQ3_S`
  - `1214-UD-Q3_K_XL`
  - `1214-UD-Q4_K_XL`
- Support for the DeepSeek-V4.1-Flash 1017 Unsloth quantized weight sets:
  - `UD-IQ2_XXS`
  - `UD-Q2_K_XL`
- File pins, catalog entries and fit data for the new quantization sets.
- A `CHANGELOG.md` and links to it from the English and Chinese READMEs.

### Changed

- GUI Surface and Client optimized.
- README files updated.

### Engine

- No engine source changes. Engine `0.1.59.1` and the existing engine package
  remain unchanged.

### Assets

- `Strata-0.2.13-dsworkstation.2-windows-x64-setup.exe`
- `Strata-0.2.13-dsworkstation.1-engine-0.1.59.1-windows-x86_64-cuda-cuda13.zip`

## v0.2.13-dsworkstation.1

### Added

- Initial fork release based on upstream Strata `0.2.13` and engine `0.1.59.1`.
- Support for the DeepSeek-V4.1-Flash 1017 Unsloth weight sets:
  - `UD-IQ3_XXS`
  - `UD-IQ3_S`
  - `UD-Q3_K_XL`
  - `UD-Q4_K_XL`

### Assets

- `Strata-0.2.13-dsworkstation.1-windows-x64-setup.exe`
- `Strata-0.2.13-dsworkstation.1-engine-0.1.59.1-windows-x86_64-cuda-cuda13.zip`

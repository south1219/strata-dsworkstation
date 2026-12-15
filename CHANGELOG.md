# Changelog

All notable changes to `strata-dsworkstation` are recorded here.

The fork is based on upstream Strata `0.2.13` and uses engine `0.1.59.1`. The
fork release revision is shown in the heading; the internal application version
remains `0.2.13`.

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
- A per-model DSpark selection for the 1214 models, pinned to the 1214 Q8_0
  DSpark file.
- A `CHANGELOG.md` and links to it from the English and Chinese READMEs.

### Changed

- DeepSeek model versions in the client are now ordered as:
  1. 1214 UD
  2. 1017 UD
  3. 1017 ISTA

  Each group is sorted by download size from small to large. Downloaded models
  remain at the top of the list and follow the same order.
- Updated the English and Chinese README files for the 1214 and 1017 additions.

### Engine

- No engine source changes. Engine `0.1.59.1` and the existing engine package
  remain unchanged.

### Assets

- `Strata-0.2.13-dsworkstation.2-windows-x64-setup.exe`
- `Strata-0.2.13-dsworkstation.1-engine-0.1.59.1-windows-x86_64-cuda-cuda13.zip`

## v0.2.13-dsworkstation.1 — 2026-12-13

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

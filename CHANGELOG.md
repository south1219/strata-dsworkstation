# Changelog

All notable changes to `strata-dsworkstation` are recorded here.

The fork is based on upstream Strata `0.2.13` and uses engine `0.1.59.4`. The
fork release version is also the internal application version.

## v0.2.13-dsworkstation.5

### Changed

- Engine `0.1.59.4`: RAM allocation optimized. To avoid RAM auto paging triggered, the engine now automatically limits the physical RAM usage for CPU experts storage.
- Client: engine `v0.1.59.4` support added.
- A manual `import engine packages` entry added, and bug fixes.

### Assets

- `Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe`
- `Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip`

## v0.2.13-dsworkstation.4

### Changed

- Engine `0.1.59.3`: adapted whole-block uneven full tensor parallel for GGUF;
  automatic TP2/TP4/TP8 selection for 2/4/8 cards; hetero TP planner;
  CPU-native chunked prefill enabled by default where its single-trunk-group
  conditions are legal; DSpark helper-only kept experimental and disabled by
  default; stale chunk/helper warnings corrected.
- Client: engine `v0.1.59.3` support added and bug fixes.
- DeepSeek planner no longer writes an explicit `--tp`: it now follows the engine's
  own default split and updates its display text accordingly.
- Added `--hetero-tp` and `--dspark-helper` to the DeepSeek argument pass-through
  and help lists. The default chunk size policy is unchanged.

### Assets

- `Strata-0.2.13-dsworkstation.4-windows-x64-setup.exe`
- `Strata-0.2.13-dsworkstation.4-engine-0.1.59.3-windows-x86_64-cuda-cuda13.zip`

## v0.2.13-dsworkstation.3 

### Changed

- Engine fixes, now the engine can correctly load and run engram shards with Q5_K, Q8_0, and BF16 quants.
- Client: engine `v0.1.59.2` support added.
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

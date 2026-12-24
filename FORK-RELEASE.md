# GitHub fork and release checklist

This document describes the intended publication of `strata-dsworkstation`. It
is a fork of <https://github.com/Niko1221/Strata>, based on the upstream
`v0.2.13` tag. It is not an official Strata release.

Planned repository: <https://github.com/south1219/strata-dsworkstation>.

## Names

```text
Repository: strata-dsworkstation
Branch:     dsworkstation
Tag:        v0.2.13-dsworkstation.5
Release:    Strata 0.2.13 dsworkstation — higher-precision DeepSeek V4.1
```

Do not create or move a tag named `v0.2.13` in the fork. Keep the upstream tag
untouched and add the fork tag beside it.

## Preconditions

Before publishing:

1. Create the GitHub fork under the chosen account or organisation.
2. Confirm that the account does not already contain a repository named
   `strata-dsworkstation`.
3. Confirm redistribution rights for any CUDA/cuBLAS DLLs in the release
   bundle. The fork README records the NVIDIA CUDA EULA basis used for the
   Windows `cublas64_13.dll` and `cublasLt64_13.dll` runtime files.
4. Keep the upstream `LICENSE`, the third-party notices and the fork
   disclaimers.
5. Do not include model weights in the repository or release assets.
6. Check that the patch contains part 1, part 2 and part 4, and does **not**
   contain the automatic-update-disable changes (part 3).

## Branch creation

The simplest workflow is to fork upstream on GitHub, clone that fork, and
checkout the upstream tag:

```text
git clone https://github.com/south1219/strata-dsworkstation.git
cd strata-dsworkstation
git remote add upstream https://github.com/Niko1221/Strata.git
git fetch upstream --tags
git checkout -b dsworkstation v0.2.13
```

Set a private GitHub noreply identity before committing. The account ID is
`363521447`:

```text
git config user.name south1219
git config user.email 363521447+south1219@users.noreply.github.com
```

The email can be changed before the first push. After a commit is public,
changing it requires rewriting history.

Copy this source tree over the checkout, preserving the `.git` directory. Then
review the diff:

```text
git status
git diff --stat
git diff
```

The expected changes are the engine UD support, the Control model/setup files,
the Host load files and the fork documentation. There should be no
`fork-policy.mjs`, no `strata_control/fork.py`, no `FORK_BUILD` code and no
automatic-update changes.

## Commit sequence

Keep the changes reviewable:

```text
engine: add higher-precision DeepSeek V4.1 UD support
control: add UD model tables and workstation fit handling
host: load installed models with current context/low-RAM settings
docs: document the dsworkstation fork and its limits
```

Commit only the intended files. Do not commit `node_modules`, `dist`,
`target`, `__pycache__`, engine binaries or model weights.

## Validation evidence

At minimum record:

```text
Host:    npm run typecheck
Host:    npm run build
Control: python -m compileall strata_control
Engine:  build / load result for the exact binary used in the release
```

Also record what was not tested. For v0.2.13-dsworkstation.5 the development
session verified Host typecheck/build and the focused Settings > Engine import
tests, the client DeepSeek H_RAM planner tests, the engine build and H_RAM unit
checks, and a `UD-Q4_K_XL` load with engine 0.1.59.4 (`context=131072`,
`--mmap-experts auto`). It has not verified every UD set end-to-end; the GUI
import flow and the installed release are for the owner's manual testing.

## Tag and release

```text
git push origin dsworkstation
git tag -a v0.2.13-dsworkstation.5 -m "Strata 0.2.13 dsworkstation unofficial fork"
git push origin v0.2.13-dsworkstation.5
```

Create a GitHub Release targeting the new tag and mark it as an unofficial
fork/pre-release.

Release assets (only these two):

```text
Strata-0.2.13-dsworkstation.5-windows-x64-setup.exe
Strata-0.2.13-dsworkstation.5-engine-0.1.59.4-windows-x86_64-cuda-cuda13.zip
```

Do not upload a minimal patch, source ZIP, engine-source ZIP or checksum file.
Record the SHA-256 hashes of the two assets in the release notes instead.

The Windows installer is built from this source tree and contains the client,
Host and Control, but no model weights or engine. The separate engine ZIP is
the unsigned local `engine-component.json` package for `0.1.59.4`; it carries
cuBLAS runtime DLLs whose distribution basis is recorded in the README.

## Repository metadata

Suggested description:

```text
Unofficial Strata 0.2.13 fork adding higher-precision Unsloth UD
DeepSeek-V4.1-Flash support for large-memory, multi-GPU workstations.
```

Suggested topics:

```text
strata deepseek deepseek-v4 unsloth quantization multi-gpu workstation cuda local-ai
```

## Do not

- Do not call the fork official.
- Do not upload model weights.
- Do not upload personal paths, credentials or local logs.
- Do not include the automatic-update-disable changes in this release.
- Do not reuse the upstream `v0.2.13` tag.

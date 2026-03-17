# MSP → MSL Conversion via GitHub Actions

Converts MoNA MSP (e.g. `MoNA-export-GC-MS_Spectra.msp`) to NIST MSL format using x86_64 Linux, which works where Mac/ARM fails.

## Quick Start

1. **Create a new GitHub repo** (e.g. `msp-to-msl`)

2. **Push this folder** to the repo:
   ```bash
   cd run_msp_to_msl_github
   git init
   git add .
   git commit -m "Add MSP to MSL workflow"
   git remote add origin https://github.com/YOUR_USERNAME/msp-to-msl.git
   git push -u origin main
   ```

3. **Run the workflow**: GitHub → Your repo → Actions → "MSP to MSL" → "Run workflow"

4. **Download the artifact**: After the run completes (~5–10 min), click the run → Artifacts → download `MoNA-GC-MS-MSL`

5. **Use in OpenChrom**: Add the downloaded MSL folder to Preferences → Identifier → File Identifier

## Default: MoNA GC-MS (19k spectra)

The workflow downloads and converts the MoNA GC-MS library by default. You can optionally provide a different MSP URL when running the workflow.

## Why GitHub Actions?

- msp2lib uses Wine + LIB2NIST (Windows) inside Docker
- Wine fails on Apple Silicon (ARM) with `prctl(PR_SET_SECCOMP)` and `relocate_ntdll` errors
- GitHub Actions runs on x86_64 Ubuntu where it works

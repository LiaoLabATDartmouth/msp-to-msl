# MSP → MSL Conversion via GitHub Actions

Converts MoNA MSP (e.g. `MoNA-export-GC-MS_Spectra.msp`) to NIST MSL format using x86_64 Linux, which works where Mac/ARM fails.

## Quick Start

1. **Create a new GitHub repo**: https://github.com/new?name=msp-to-msl  
   - Leave "Add a README" **unchecked** (empty repo)

2. **Log in to GitHub** (if needed):
   ```bash
   gh auth login
   ```

3. **Push and run**:
   ```bash
   cd run_msp_to_msl_github
   git add -A && git commit -m "Add workflow" 2>/dev/null || true
   git remote add origin https://github.com/YOUR_USERNAME/msp-to-msl.git
   git push -u origin main
   ```
   The workflow runs automatically on push.

4. **Download the artifact**: GitHub → Your repo → Actions → click the latest run → Artifacts → `MoNA-GC-MS-MSL`

5. **Use in OpenChrom**: Add the downloaded MSL folder to Preferences → Identifier → File Identifier

## Default: MoNA GC-MS (19k spectra)

The workflow downloads and converts the MoNA GC-MS library by default. You can optionally provide a different MSP URL when running the workflow.

## Why GitHub Actions?

- msp2lib uses Wine + LIB2NIST (Windows) inside Docker
- Wine fails on Apple Silicon (ARM) with `prctl(PR_SET_SECCOMP)` and `relocate_ntdll` errors
- GitHub Actions runs on x86_64 Ubuntu where it works

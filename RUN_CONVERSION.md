# Run MSP → MSL Conversion (MoNA GC-MS)

Conversion fails on Mac/ARM due to Wine. Use GitHub Actions (x86_64) instead.

## One-time setup (run in Terminal)

```bash
# 1. Log in to GitHub (opens browser)
gh auth login

# 2. Run conversion (creates repo, pushes, runs workflow)
cd /Users/f007qkp/Documents/Liaolab_Projects/MFA/run_msp_to_msl_github
./SETUP_AND_RUN.sh
```

## After ~5–10 minutes

1. Open the Actions URL printed by the script
2. Click the latest run → Artifacts → **MoNA-GC-MS-MSL** → Download
3. Unzip and add the MSL folder to OpenChrom: Preferences → Identifier → File Identifier

## Alternative: Manual push

If you prefer not to use `gh`:

1. Create repo: https://github.com/new?name=msp-to-msl (empty)
2. Push:
   ```bash
   cd /Users/f007qkp/Documents/Liaolab_Projects/MFA/run_msp_to_msl_github
   git remote add origin https://github.com/YOUR_USERNAME/msp-to-msl.git
   git push -u origin main
   ```
3. Workflow runs automatically. Download artifact from Actions.

---
title: Setup
---

This exercise runs on the **Fermilab Elastic Analysis Facility (EAF)** using JupyterLab and a modern Python columnar analysis stack (`coffea`, `uproot`, `awkward`, `hist`, `mplhep`, `correctionlib`). All required packages are pre-installed in the EAF **Coffea** image—no `pip install` is needed.

## 1. Log into the FNAL Elastic Analysis Facility (EAF)

1. Open [https://analytics.fnal.gov](https://analytics.fnal.gov) in your browser and sign in with your **Fermilab Services (SSO)** credentials.
2. When prompted to select a server profile / container image, choose the **CMS / Coffea** notebook image with standard CPU/memory resources (e.g., 2–4 cores, 4–8 GB RAM).
3. Wait for your JupyterLab session to start.

## 2. Clone the Exercise Repository

Open a **Terminal** in JupyterLab (or use the Git extension) and clone the repository:

```bash
git clone https://github.com/FNALLPC/Jets-CMSDAS.git
cd Jets-CMSDAS/notebooks
```

You will see the four exercise notebooks:

- `Jets_101.ipynb`
- `Pileup.ipynb`
- `Jet_Energy_Corrections.ipynb`
- `Jet_Substructure.ipynb`

All input files and corrections are pre-configured automatically in the notebooks—you do not need to download any data manually.

:::::::::::::::::::::::::::::::::::::::::: callout

### If XRootD Prompts for Credentials

If you see an XRootD authentication error when opening the input files in a notebook, open a JupyterLab terminal and initialize your CMS VOMS proxy:

```bash
voms-proxy-init -voms cms -rfc
```

::::::::::::::::::::::::::::::::::::::::::::::::::

## 3. Alternative Environments: `cmslpc` (CVMFS) or Local (`pixi`)

If you are not using EAF, you can run the exact same environment via CVMFS on `cmslpc` or with `pixi` on your local machine:

- **On `cmslpc` (using the CVMFS Coffea container via `apptainer` — no installation needed):**

  ```bash
  apptainer exec -B /cvmfs -B "$PWD" -B "$X509_USER_PROXY" \
    /cvmfs/unpacked.cern.ch/registry.hub.docker.com/coffeateam/coffea-dask-almalinux9:2026.9.0-py3.12 \
    jupyter lab --no-browser
  ```

- **Locally (using [pixi](https://pixi.sh) for a reproducible environment):**

  ```bash
  pixi init jets-cmsdas && cd jets-cmsdas
  pixi add python=3.12 coffea uproot awkward hist mplhep correctionlib fsspec-xrootd jupyterlab
  pixi run jupyter lab
  ```

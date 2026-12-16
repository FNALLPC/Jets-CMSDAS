---
title: Setup
---

This exercise runs on the **Fermilab Elastic Analysis Facility (EAF)** using JupyterLab and a modern Python columnar analysis stack (`coffea`, `uproot`, `awkward`, `hist`, `mplhep`, `correctionlib`).

## 1. Log into the FNAL Elastic Analysis Facility (EAF)

1. Open [https://analytics.fnal.gov](https://analytics.fnal.gov) in your browser and sign in with your **Fermilab Services (SSO)** credentials.
2. When prompted to select a server profile / container image, choose a **CMS / Coffea** notebook image with standard CPU/memory resources (e.g., 2–4 cores, 4–8 GB RAM).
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

## 3. Running Locally or on `cmslpc` (Optional)

If you prefer to run on `cmslpc` or locally, ensure you have Python 3.10+ and the required packages installed:

```bash
pip install coffea uproot awkward hist mplhep correctionlib fsspec-xrootd jupyterlab
```

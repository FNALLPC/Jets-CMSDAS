---
title: Setup
---

This exercise is designed to run on the **Fermilab Elastic Analysis Facility (EAF)** using JupyterLab and a modern Python columnar analysis stack (`coffea`, `uproot`, `awkward`, `hist`, `mplhep`, `correctionlib`).

## 1. Log into the FNAL Elastic Analysis Facility (EAF)

1. Open [https://analytics.fnal.gov](https://analytics.fnal.gov) in your browser and sign in with your **Fermilab Services (SSO)** credentials.
2. When prompted to select a server profile / container image, choose a **CMS / Coffea** notebook image (which includes `coffea`, `uproot`, `awkward`, `hist`, `mplhep`, `correctionlib`, and `xrootd`) with standard CPU/memory resources (e.g., 2–4 cores, 4–8 GB RAM).
3. Wait for your JupyterLab session to start.

:::::::::::::::::::::::::::::::::::::::::: callout

### Accessing Data via XRootD & EOS

On EAF, input NanoAOD files are read from FNAL EOS (`/store/user/cmsdas/2027/short_exercises/jets/`) via XRootD (`root://cmseos.fnal.gov/`) and JSONPOG corrections from CVMFS (`/cvmfs/cms.cern.ch/rsync/cms-nanoAOD/jsonpog-integration/`).

If you need a VOMS proxy for XRootD access inside your EAF terminal, run:

```bash
voms-proxy-init -voms cms -rfc
```

::::::::::::::::::::::::::::::::::::::::::::::::::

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

Instructor solutions are in `notebooks/solutions/`.

## 3. Running Locally or on `cmslpc` (Optional)

If you prefer to run on `cmslpc` or locally, ensure you have Python 3.10+ and install the required packages in a virtual environment or Conda environment:

```bash
pip install coffea uproot awkward hist mplhep correctionlib fsspec-xrootd jupyterlab
```

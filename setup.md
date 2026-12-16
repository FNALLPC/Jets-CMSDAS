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

### Option A: Running on `cmslpc` via SSH + CVMFS Container

If you are working on `cmslpc` over SSH instead of EAF, you can launch JupyterLab directly from the CVMFS Coffea container and forward the port to your local browser:

1. **On `cmslpc`** (after `ssh <username>@cmslpc-el9.fnal.gov`), note the exact node name with `hostname` (e.g., `cmslpc351.fnal.gov`), initialize your proxy, and start JupyterLab inside the container:

   ```bash
   hostname
   voms-proxy-init -voms cms -rfc
   cd Jets-CMSDAS/notebooks
   MPLCONFIGDIR=/tmp/matplotlib apptainer exec \
     -B /cvmfs -B "$PWD" -B "$X509_USER_PROXY" \
     /cvmfs/unpacked.cern.ch/registry.hub.docker.com/coffeateam/coffea-dask-almalinux9:2026.9.0-py3.12 \
     jupyter lab --no-browser --port=8888
   ```

   *(If port `8888` is already in use on that node, pick another port such as `8889` and use the same port in the next step.)*

2. **On your local machine**, open a **second terminal** and create an SSH tunnel to that exact `cmslpc` node:

   ```bash
   ssh -N -L 8888:localhost:8888 <username>@<node>.fnal.gov
   ```

3. **In your local browser**, open the `http://localhost:8888/lab?token=...` URL printed by JupyterLab in step 1.

### Option B: Running Locally with `pixi`

If you want to run on your own laptop, you can create a reproducible environment with [pixi](https://pixi.sh):

```bash
pixi init jets-cmsdas && cd jets-cmsdas
pixi add python=3.12 coffea uproot awkward hist mplhep correctionlib fsspec-xrootd jupyterlab
pixi run jupyter lab
```

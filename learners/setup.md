---
title: Setup
---

This exercise runs on the **Fermilab Elastic Analysis Facility (EAF)** using JupyterLab and a modern Python columnar analysis stack (`coffea`, `uproot`, `awkward`, `hist`, `mplhep`, `correctionlib`). All required packages are pre-installed in the EAF **Coffea** image—no `pip install` is needed.

## 1. Log into the FNAL Elastic Analysis Facility (EAF)

For full details on EAF, see the [FNAL EAF Documentation](https://eafdocs.fnal.gov/master/index.html).

:::::::::::::::::::::::::::::::::::::::::: callout

### Accessing EAF from Off-Site (VPN or SSH SOCKS Tunnel)

EAF (`analytics.fnal.gov`) and `eafdocs.fnal.gov` require either being on the Fermilab network / **Fermilab VPN**, or using an **SSH SOCKS5 tunnel** via `cmslpc`:

1. Obtain a Kerberos ticket and open a SOCKS5 tunnel in a terminal on your local machine:

   ```bash
   kinit <username>@FNAL.GOV
   ssh -N -D 9999 <username>@cmslpc-el9.fnal.gov
   ```

2. Configure your browser (e.g., Firefox or Chrome with FoxyProxy) to use SOCKS5 proxy `127.0.0.1` on port `9999` (with DNS over SOCKS enabled).

::::::::::::::::::::::::::::::::::::::::::::::::::

1. Open [https://analytics.fnal.gov](https://analytics.fnal.gov) in your browser and sign in with your **Fermilab Services (SSO)** credentials.
2. On the JupyterHub home page, click **Start My Server**:

   ![JupyterHub Start My Server](fig/eaf_start_server.png){alt='EAF JupyterHub home page showing Start My Server button'}

3. Under the **CMS** card, select **CPU Interactives** and choose **AL9 with `coffea2026.x`** from the dropdown:

   ![EAF CMS CPU Interactives profile](fig/eaf_cms_profile.png){alt='EAF CMS card with CPU Interactives AL9 selected'}

4. If prompted with *Server not running*, click **Launch Server** and wait for your JupyterLab session to start:

   ![EAF Launch Server](fig/eaf_launch_server.png){alt='EAF Server not running page with Launch Server button'}

## 2. Open a Terminal and Clone the Exercise Repository

1. In the JupyterLab **Launcher**, click **Terminal** under the **Other** section:

   ![EAF JupyterLab Launcher](fig/eaf_jupyterlab_launcher.png){alt='EAF JupyterLab Launcher showing Terminal icon under Other'}

2. In the terminal, clone the repository:

   ```bash
   git clone https://github.com/FNALLPC/Jets-CMSDAS.git
   cd Jets-CMSDAS/notebooks
   ```

3. Using the file browser on the left side of JupyterLab, navigate to `Jets-CMSDAS/notebooks/` and open the four exercise notebooks in order. When prompted to select a kernel, choose **`Python 3 (ipykernel) [conda env:base]`** *(do not select `Python (Pixi)`)*:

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

1. **On `cmslpc`** (after `ssh <username>@cmslpc-el9.fnal.gov`), note the exact node name with `hostname` (e.g., `cmslpc351.fnal.gov`), clone the repo into your `~/nobackup` area (to avoid home-directory quota limits), initialize your proxy, and start JupyterLab inside the container:

   ```bash
   hostname
   cd ~/nobackup
   git clone https://github.com/FNALLPC/Jets-CMSDAS.git
   cd Jets-CMSDAS/notebooks
   voms-proxy-init -voms cms -rfc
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

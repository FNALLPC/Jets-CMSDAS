---
title: Setup
---

This exercise runs on the **Fermilab Elastic Analysis Facility (EAF)** using JupyterLab and a modern Python columnar analysis stack (`coffea`, `uproot`, `awkward`, `hist`, `mplhep`, `correctionlib`). All required packages are pre-installed in the EAF **Coffea** image—no `pip install` is needed.

## 1. Log into the FNAL Elastic Analysis Facility (EAF)

For full details on EAF, see the [FNAL EAF Documentation](https://eafdocs.fnal.gov/master/index.html).

:::::::::::::::::::::::::::::::::::::::::: callout

### Accessing EAF from Off-Site (VPN or SSH SOCKS Tunnel)

EAF (`eaf.fnal.gov`) and `eafdocs.fnal.gov` require either being on the Fermilab network / **Fermilab VPN**, or using an **SSH SOCKS5 tunnel** via `cmslpc`:

1. Obtain a Kerberos ticket and open a SOCKS5 tunnel in a terminal on your local machine:

   ```bash
   kinit <username>@FNAL.GOV
   ssh -N -D 9999 <username>@cmslpc-el9.fnal.gov
   ```

2. Configure your browser (e.g., Firefox or Chrome with FoxyProxy) to use SOCKS5 proxy `127.0.0.1` on port `9999` (with DNS over SOCKS enabled).

::::::::::::::::::::::::::::::::::::::::::::::::::

1. Open [https://eaf.fnal.gov](https://eaf.fnal.gov) in your browser and sign in with your **Fermilab Services (SSO)** credentials.
2. On the JupyterHub home page, click **Start My Server**:

   ![JupyterHub Start My Server](fig/eaf_start_server.png){alt='EAF JupyterHub home page showing Start My Server button'}

3. Under the **CMS** card, select **CPU Interactives** and choose **AL9 with `coffea2026.x`** from the dropdown:

   ![EAF CMS CPU Interactives profile](fig/eaf_cms_profile.png){alt='EAF CMS card with CPU Interactives AL9 selected'}

4. If prompted with *Server not running*, click **Launch Server** and wait for your JupyterLab session to start:

   ![EAF Launch Server](fig/eaf_launch_server.png){alt='EAF Server not running page with Launch Server button'}

## 2. Open a Terminal and Clone the Exercise Repository

1. In the JupyterLab **Launcher**, click **Terminal** under the **Other** section:

   ![EAF JupyterLab Launcher](fig/eaf_jupyterlab_launcher.png){alt='EAF JupyterLab Launcher showing Terminal icon under Other'}

2. In the terminal, obtain a Fermilab Kerberos ticket (so XRootD can read the input files from FNAL EOS) and clone the repository:

   ```bash
   kinit <username>@FNAL.GOV
   git clone https://github.com/FNALLPC/Jets-CMSDAS.git
   cd Jets-CMSDAS/notebooks
   ```

3. Using the file browser on the left side of JupyterLab, navigate to `Jets-CMSDAS/notebooks/` and open the exercise notebooks in order. When prompted to select a kernel, choose **`Python 3 (ipykernel) [conda env:base]`** *(do not select `Python (Pixi)`)*:

- `Jets_101.ipynb`
- `Jet_Energy_Corrections.ipynb`
- `Jet_Substructure.ipynb`
- `Pileup.ipynb` *(Extra)*

All input files and corrections are pre-configured automatically in the notebooks—you do not need to download any data manually.

:::::::::::::::::::::::::::::::::::::::::: callout

### FNAL EOS Authentication on EAF

Running `kinit <username>@FNAL.GOV` in the EAF Terminal (with your Fermilab Kerberos password, the same password you use for `cmslpc`) is all that is needed to read the FNAL EOS input files via XRootD—no Grid certificate or VOMS proxy upload is required. *(If you already have a CMS VOMS proxy initialized in your `cmslpc` `/uscms/home/<username>` area, EAF shares that directory and will also pick it up automatically.)*

::::::::::::::::::::::::::::::::::::::::::::::::::

## 3. Alternative Environment: `cmslpc` (SSH + CVMFS Container)

If you are not using EAF, you can run the exact same environment on `cmslpc` via CVMFS (where both XRootD and `/cvmfs/cms-griddata.cern.ch` are available) and forward JupyterLab to your local browser:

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

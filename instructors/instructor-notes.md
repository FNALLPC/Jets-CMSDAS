---
title: 'Instructor Notes'
---

## Data Storage & Preparation (FNAL EOS)

All input NanoAODv15 datasets (`RunIII2024Summer24NanoAODv15`) for the exercise are stored on FNAL EOS at:

```text
/store/user/cmsdas/2027/short_exercises/jets/RunIII2024Summer24NanoAODv15/
```

and accessed by the notebooks via XRootD (`root://cmseos.fnal.gov/`).

### Copying Datasets from CERN EOS to FNAL EOS

If you need to re-populate or update the FNAL EOS mirror from CERN EOS, run `scripts/copy_datasets_cern_to_fnal.sh` on `cmslpc` (or EAF) with a valid CMS VOMS proxy and an LCG/XRootD environment:

```bash
voms-proxy-init -voms cms -rfc
source /cvmfs/sft.cern.ch/lcg/views/LCG_109a_geant4ext20260605/x86_64-el9-gcc13-opt/setup.sh
bash scripts/copy_datasets_cern_to_fnal.sh
```

### Dataset Configuration (`notebooks/dataset_config.py`)

`notebooks/dataset_config.py` centralizes all dataset and `correctionlib` JSON paths:

- Default (`CMSDAS_DATA_SITE=fnal`): reads from `root://cmseos.fnal.gov//store/user/cmsdas/2027/short_exercises/jets/...`
- Local FNAL EOS (`CMSDAS_DATA_SITE=fnal_local`): reads from `/eos/uscms/store/user/cmsdas/2027/short_exercises/jets/...`
- CERN EOS (`CMSDAS_DATA_SITE=cern`): reads from `root://eosuser.cern.ch//eos/user/c/cmsdas/2026/short-ex-jet/...`
- Custom local directory: set `CMSDAS_DATA_BASE=/path/to/dir`

Corrections (`jet_jerc.json.gz`, `jetid.json.gz`, and `puWeights_BCDEFGHI.json.gz`) are read from `/cvmfs/cms-griddata.cern.ch/cat/metadata/...`, while `regJet_jerc.json.gz` is bundled in `notebooks/files/regJet_jerc.json.gz`.

## Testing Notebooks on `cmslpc`

To test-execute the notebooks non-interactively on `cmslpc` using the Coffea Apptainer container:

```bash
apptainer exec -B /cvmfs -B "$PWD" -B "$X509_USER_PROXY" \
  /cvmfs/unpacked.cern.ch/registry.hub.docker.com/coffeateam/coffea-dask-almalinux9:2026.9.0-py3.12 \
  jupyter nbconvert --to notebook --execute notebooks/Jets_101.ipynb --output-dir /tmp/nb_out
```

## Instructor Solutions

Instructor solutions are located in `notebooks/solutions/` (currently `Jet_Energy_Corrections_solutions.ipynb`).

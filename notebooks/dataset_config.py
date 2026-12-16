"""Centralized dataset and correctionlib paths for CMSDAS Jan 2027 (FNAL LPC / EAF).

By default, files are read from FNAL EOS via XRootD:
    root://cmseos.fnal.gov//store/user/cmsdas/2027/short-ex-jet/RunIII2024Summer24NanoAODv15

Set CMSDAS_DATA_SITE=cern to test against CERN EOS (2026 mirror) before FNAL EOS transfer,
or set CMSDAS_DATA_BASE=/path/to/local/dir to override with a local directory.
"""

import os

_BASES = {
    "fnal": "root://cmseos.fnal.gov//store/user/cmsdas/2027/short_exercises/jets/RunIII2024Summer24NanoAODv15",
    "fnal_local": "/eos/uscms/store/user/cmsdas/2027/short_exercises/jets/RunIII2024Summer24NanoAODv15",
    "cern": "root://eosuser.cern.ch//eos/user/c/cmsdas/2026/short-ex-jet/RunIII2024Summer24NanoAODv15",
}

_SITE = os.environ.get("CMSDAS_DATA_SITE", "fnal")
DATA_BASE = os.environ.get("CMSDAS_DATA_BASE", _BASES[_SITE])

_REL_PATHS = {
    "qcd": "QCD-4Jets_Bin-HT-400to600_TuneCP5_13p6TeV_madgraphMLM-pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/2810000/44bfce70-3035-4adc-8ce8-c8006e36d5ac.root",
    "ttbar_semilep": "TTtoLNu2Q_TuneCP5_13p6TeV_powheg-pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/2540000/3eefd0bd-f08d-4c54-bb0b-7cccd19b4576.root",
    "ttbar_had": "TTto4Q_TuneCP5_13p6TeV_powheg-pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/120000/4b74f791-673b-4b21-be3e-c9287790bc40.root",
    "rsgluon": "RSGravTo2Glu_Par-kMpl01-M-100_TuneCP5_13p6TeV_pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/2820000/020ef918-15c2-41c7-801d-5de8b473e49c.root",
    "zjets": "Zto2Q-4Jets_Bin-HT-400to800_TuneCP5_13p6TeV_madgraphMLM-pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/2520000/000916f8-f457-4d29-a64a-378ba6aa7ff1.root",
    "higgs": "GluGluH-Hto2B_Bin-PT-200_Par-M-125_TuneCP5_13p6TeV_powhegMINLO-pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/120000/38914465-c1cd-4933-b3d6-af00a2e54db1.root",
}

DATASETS = {name: f"{DATA_BASE}/{rel}" for name, rel in _REL_PATHS.items()}

CORRECTIONS = {
    "jerc": "/cvmfs/cms-griddata.cern.ch/cat/metadata/JME/Run3-24CDEReprocessingFGHIPrompt-Summer24-NanoAODv15/2026-07-16/jet_jerc.json.gz",
    "jetid": "/cvmfs/cms-griddata.cern.ch/cat/metadata/JME/Run3-24CDEReprocessingFGHIPrompt-Summer24-NanoAODv15/2026-07-16/jetid.json.gz",
    "jetvetomaps": "/cvmfs/cms-griddata.cern.ch/cat/metadata/JME/Run3-24CDEReprocessingFGHIPrompt-Summer24-NanoAODv15/2026-07-16/jetvetomaps.json.gz",
    "pu_weights": "/cvmfs/cms-griddata.cern.ch/cat/metadata/LUM/Run3-24CDEReprocessingFGHIPrompt-Summer24-NanoAODv15/latest/puWeights_BCDEFGHI.json.gz",
    "reg_jerc": os.path.join(os.path.dirname(__file__), "files", "regJet_jerc.json.gz"),
}

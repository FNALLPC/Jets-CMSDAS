---
title: 'Reference'
---

## Run 3 NanoAODv15 Jet Quick Reference

### Key Jet Collections

| Collection | Description | Key Branches |
|---|---|---|
| `events.Jet` | AK4 PF PUPPI jets ($p_{\mathrm{T}} > 15$ GeV) | `pt`, `eta`, `phi`, `mass`, `rawFactor`, `area`, `chHEF`, `neHEF`, `neEmEF`, `chEmEF`, `muEF`, `btagUParTAK4B`, `hadronFlavour` |
| `events.FatJet` | AK8 PF PUPPI jets ($p_{\mathrm{T}} > 170$ GeV) | `pt`, `eta`, `phi`, `mass`, `msoftdrop`, `tau1`, `tau2`, `tau3`, `n2b1`, `globalParT3_WvsQCD`, `globalParT3_withMassWvsQCD` |
| `events.GenJet` | AK4 MC truth jets (no detector effects) | `pt`, `eta`, `phi`, `mass` |

### Official CVMFS `correctionlib` Paths (Run 3 2024 Summer24)

Base directory: `/cvmfs/cms-griddata.cern.ch/cat/metadata/JME/Run3-24CDEReprocessingFGHIPrompt-Summer24-NanoAODv15/2026-07-16/`

- **Jet ID**: `jetid.json.gz` (`AK4PUPPI_Tight`, `AK4PUPPI_TightLeptonVeto`)
- **Jet Veto Maps**: `jetvetomaps.json.gz` (`Summer24Prompt24_RunBCDEFGHI_V1`, `type="jetvetomap"`)
- **JEC & JER**: `jet_jerc.json.gz` (`Summer24Prompt24_V5_MC_L1L2L3Res_AK4PFPuppi`, `Summer24Prompt24_JRV2_MC_PtResolution_AK4PFPuppi`, `Summer24Prompt24_JRV2_MC_ScaleFactor_AK4PFPuppi`)
- **Pileup Weights (LUM)**: `/cvmfs/cms-griddata.cern.ch/cat/metadata/LUM/Run3-24CDEReprocessingFGHIPrompt-Summer24-NanoAODv15/latest/puWeights_BCDEFGHI.json.gz`

### Standard 5-Step Run 3 AK4 Jet Recipe

1. **Jet ID**: Apply `AK4PUPPI_Tight` via `correctionlib` (`jetid.json.gz`).
2. **Jet Veto Maps**: Mask dead/hot $(\eta, \phi)$ regions (`jetvetomaps.json.gz`).
3. **JEC**: Undo NanoAOD `rawFactor` (`pt_raw = pt * (1 - rawFactor)`) and apply latest `L1L2L3Res` JECs.
4. **JER Smearing (MC only)**: Apply hybrid JER smearing + JEC/JER up/down systematics.
5. **Kinematic Cuts & Overlap Removal**: Apply $p_{\mathrm{T}}, |\eta|$ cuts and remove jets within $\Delta R < 0.4$ of selected leptons/photons.

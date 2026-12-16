---
site: sandpaper::sandpaper_site
---

Welcome to the **CMS Data Analysis School (CMSDAS) January 2027** Jet Analysis Short Exercise at **FNAL LPC**!

This tutorial provides the foundational knowledge and hands-on Python/columnar tools needed to work with jets in a Run 3 CMS physics analysis:

1. **Jets 101**: What jets are, how they are reconstructed (anti-$k_T$, PF candidates, AK4 vs AK8), and how to inspect them in Run 3 NanoAOD using `coffea`, `awkward`, and `uproot`.
2. **Pileup & Jet ID**: How pileup affects jet reconstruction, PUPPI vs CHS, Jet IDs, and pileup reweighting with `correctionlib`.
3. **Jet Energy Corrections & Resolution (JEC/JER)**: How raw jet energies are calibrated (MCTruth, L2L3Residual, uncertainties, and JER smearing) using `correctionlib`.
4. **Jet Substructure**: Grooming (SoftDrop), $N$-subjettiness ($\tau_{21}$, $\tau_{32}$), energy correlation functions, and boosted $W/Z/H/t$ tagging with AK8 jets.

:::::::::::::::::::::::::::::::::::::::::: prereq

### Prerequisites

Before starting the exercises, please follow the [Setup instructions](learners/setup.md) to log into the **FNAL Elastic Analysis Facility (EAF)**, launch a JupyterLab session, and clone this repository.

::::::::::::::::::::::::::::::::::::::::::::::::::

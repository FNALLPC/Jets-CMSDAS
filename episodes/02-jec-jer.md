---
title: "Jet Energy Corrections and Resolution"
teaching: 25
exercises: 20
---

:::::::::::::::::::::::::::::::::::::: questions

- Why do reconstructed jets need Jet Energy Corrections (JECs), and how does Run 3 PUPPI calibration differ from Run 2?
- Which calibrations apply to Data vs. Simulation (MC)?
- What is Jet Energy Resolution (JER), and how are JEC/JER uncertainties propagated in an analysis?

::::::::::::::::::::::::::::::::::::::::::::::::

::::::::::::::::::::::::::::::::::::: objectives

- Understand the Run 3 PUPPI JEC chain and the difference between Data and MC calibrations.
- Undo production-time JECs (`rawFactor`) and apply the latest JECs, uncertainties, and JER smearing via `correctionlib`.
- Understand why multi-era analyses use regrouped JEC uncertainty sources instead of a single `Total` source.

::::::::::::::::::::::::::::::::::::::::::::::::

## 1. Jet Energy Corrections (Run 3 PUPPI)

<figure>
  <img src="fig/episode3/jes_jer_concept.svg" alt="Jet Energy Scale (JES) mean shift vs Jet Energy Resolution (JER) width" style="width:95%">
  <center><figcaption>Jet Energy Scale (JES) shifts the average response back to 1.0 via JECs, while Jet Energy Resolution (JER) smearing widens MC to match collision data.</figcaption></center>
</figure>

Let's define the jet $p_{\mathrm{T}}$ response $R$ as the ratio between the *measured* ($p_{\mathrm{T}}^{\mathrm{reco}}$) and *true* ($p_{\mathrm{T}}^{\mathrm{gen}}$) transverse momentum of a jet in simulation. On average, $R \neq 1$ due to:

- Non-linear calorimeter response (especially for hadrons at low $p_{\mathrm{T}}$)
- Tracking inefficiency and dead detector material
- Particle Flow reconstruction thresholds and misidentification
- Residual pileup energy

**Jet Energy Corrections (JECs)** restore the reconstructed jet momentum (on average) back to the particle level (`GenJet`). In **Run 3**, CMS uses **PUPPI** jets as the primary collection, which suppress pileup at the constituent level and therefore **do not need a separate L1 pileup offset correction**:

![Run 3 PUPPI JERC chain](fig/episode3/Run3-JERC.png){alt='Run 3 PUPPI JEC and JER calibration chain'}

- **MC-truth corrections (`L2Relative` + `L3Absolute`)**: Correct the jet response in simulation as a function of $p_{\mathrm{T}}$, $\eta$, area, and $\rho$ so that $\langle p_{\mathrm{T}}^{\mathrm{reco}} / p_{\mathrm{T}}^{\mathrm{gen}} \rangle = 1$.
- **Residual corrections (`L2L3Residual`, Data only)**: Small data-to-MC balance corrections derived from $Z(\ell\ell)+\text{jet}$, $\gamma+\text{jet}$, and dijet balance in collision data.

| Calibration Step | Collision Data | Simulation (MC) |
|---|---|---|
| **MC-truth JEC (`L2Relative` + `L3Absolute`)** | Applied | Applied |
| **Data/MC Residual (`L2L3Residual`)** | Applied | *Not applied* (unless dummy = 1) |
| **JER Smearing** | *Not applied* | **Applied** (to match worse data resolution) |
| **JEC / JER Up & Down Systematics** | *Not applied* | **Applied** |

### Run 3 Jet Response vs. $p_{\mathrm{T}}$ and $\eta$ (2024, 13.6 TeV)

The official CMS Run 3 2024 plots below ([CMS-DP-2025-042](https://cms-jme-public.docs.cern.ch/dp-notes/CMS-DP-2025-042/)) show the simulated AK4 PUPPI jet response as a function of $p_{\mathrm{T}}$ and $\eta$, along with the data-to-MC $\eta$-dependent and $p_{\mathrm{T}}$-dependent residual calibrations:

<figure>
  <img src="fig/episode3/run3_2024_jet_response.png" alt="Run 3 2024 AK4 PUPPI simulated jet response vs pT and eta" style="width:75%">
  <center><figcaption>Simulated AK4 PUPPI jet response in 2024 (13.6 TeV) before MC-truth corrections (CMS-DP-2025-042).</figcaption></center>
</figure>

<figure>
  <img src="fig/episode3/run3_2024_eta_residual.png" alt="Run 3 2024 eta-dependent residual correction" style="width:48%">
  <img src="fig/episode3/run3_2024_pt_residual.png" alt="Run 3 2024 pT-dependent absolute residual correction" style="width:48%">
  <center><figcaption>Official 2024 data/MC residual corrections vs. $\eta$ (left) and $p_{\mathrm{T}}$ (right) from dijet, $Z+\text{jet}$, and $\gamma+\text{jet}$ balance (CMS-DP-2025-042).</figcaption></center>
</figure>

:::::::::::::::::::::::::::::::::::::: callout

### Historical Note: Run 2 CHS & L1FastJet

In Run 2, AK4 jets used Charged Hadron Subtraction (CHS), which left neutral pileup inside the jet cone and required an explicit **L1FastJet** ($\rho \cdot \text{area}$) offset subtraction before `L2L3`. In Run 3 PUPPI jets, L1FastJet is set to a dummy factor of 1.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: checklist

### Switch to Notebook — Exercise 2.1: Uncorrecting Jets

- **Notebook**: `notebooks/Jet_Energy_Corrections.ipynb` *(complete working reference in `notebooks/solutions/Jet_Energy_Corrections_solutions.ipynb`)*
- **Section**: Run the setup cells and complete **Exercise 2.1: Uncorrecting jets** (`pt_raw = pt * (1 - rawFactor)`).
- **What to inspect**: Compare `GenJet.pt` vs. `pt_raw` and look at the uncorrected jet response $p_{\mathrm{T}}^{\mathrm{raw}} / p_{\mathrm{T}}^{\mathrm{gen}}$.
- **When done**: Return here for **Discussion 2.1**.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: discussion

### Discussion 2.1

After running Exercise 2.1:
1. Why is `pt_raw` systematically lower than `GenJet.pt`?
2. Is the response deficit larger at low $p_{\mathrm{T}}$ or high $p_{\mathrm{T}}$, and why?

::::::::::::::::::::::::::::::::::::::

---

## 2. Applying Latest JECs with `correctionlib`

JECs are often updated *after* central NanoAOD production. By uncorrecting with `rawFactor` and re-applying the latest JSONPOG file via `correctionlib`, your analysis always uses up-to-date calibrations without re-skimming NanoAOD.

:::::::::::::::::::::::::::::::::::::: callout

### `json-pog` and `correctionlib`

CMS distributes official calibrations in compressed JSON files via [jsonpog-integration](https://gitlab.cern.ch/cms-nanoAOD/jsonpog-integration) and CVMFS, evaluated with [correctionlib](https://cms-nanoaod.github.io/correctionlib/). See the [CMS JME corrections documentation](https://cms-analysis-corrections.docs.cern.ch/corrections/JME/) and [Jet Energy Scale Recommendations](https://cms-jme-jerc.docs.cern.ch/recommendations/jes/) for the latest campaign tags.

In the notebook, the compound tag `Summer24Prompt24_V5_MC_L1L2L3Res_AK4PFPuppi` specifies:
- `Summer24Prompt24_V5_MC`: campaign, JEC version, and MC vs. Data
- `L1L2L3Res`: full compound correction chain
- `AK4PFPuppi`: AK4 PF PUPPI jet collection

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: checklist

### Switch to Notebook — Exercise 2.2: Before and After JECs

- **Notebook**: `notebooks/Jet_Energy_Corrections.ipynb`
- **Section**: Complete **Exercise 2.2: Before and after JECs** using `correctionlib`.
- **What to inspect**: Compare the jet $p_{\mathrm{T}}$ spectrum and response $p_{\mathrm{T}}^{\mathrm{reco}} / p_{\mathrm{T}}^{\mathrm{gen}}$ before and after applying JECs.
- **When done**: Return here for **Discussion 2.2**.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: discussion

### Discussion 2.2

After running Exercise 2.2:

1. Look closely at the jet response plot: **something looks wrong!** Why is the corrected response peaking around `~1.1` instead of `1.0`? Check what $p_{\mathrm{T}}$ (`pt` vs. `pt_raw`) was passed into `corr.evaluate(...)` and multiplied by `jec` in Exercise 2.2, and fix the double-correction bug!
2. Once fixed, how close is the mean jet response to 1 after applying JECs?
3. Which physics processes are used in data to derive the `L2Relative` ($\eta$-dependent) and `L3Absolute` / `L2L3Residual` ($p_{\mathrm{T}}$-dependent) calibrations?

::::::::::::::::::::::::::::::::::::::

---

## 3. JEC Uncertainties & Regrouped Sources

Every JEC measurement carries systematic uncertainties (from pileup, flavor composition, MC modeling, and statistical precision in $Z/\gamma+\text{jet}$ balance).

In this tutorial we evaluate the single `Total` uncertainty for simplicity. However, in a real multi-year Run 3 analysis (combining 2022, 2023, and 2024 data), you should **not** treat a single `Total` source as 100% correlated across all years. Instead, CMS provides **regrouped uncertainty sources** (~11 sources, such as `Regrouped_FlavorQCD`, `Regrouped_RelativeBal`, `Regrouped_Absolute_2024`, etc.) so that statistical/era-specific sources can be treated as uncorrelated between years while physics/modeling sources remain correlated. See the [JEC Uncertainty Sources documentation](https://cms-jme-jerc.docs.cern.ch/application/jec_uncertainty_sources) for details.

:::::::::::::::::::::::::::::::::::::: checklist

### Switch to Notebook — Exercise 2.3: JEC Uncertainties

- **Notebook**: `notebooks/Jet_Energy_Corrections.ipynb`
- **Section**: Complete **Exercise 2.3: JEC Uncertainties**.
- **What to inspect**: Plot the nominal, `Up`, and `Down` jet $p_{\mathrm{T}}$ spectra and their ratio to nominal.
- **When done**: Return here for **Challenge 2.1**.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

### Challenge 2.1

In Exercise 2.3, is the nominal histogram always bracketed between the `Up` and `Down` variations? Should it be, and why can bin migrations make ratios look asymmetric?

::::::::::::::::::::::::::::::::::::::

---

## 4. Jet Energy Resolution (JER)

Even after JECs restore the *average* energy scale to 1, individual jets fluctuate due to showering and detector resolution. The width of the response distribution is the **Jet Energy Resolution (JER)**.

Because collision data has slightly worse resolution than simulation, **MC jets must be smeared** with JER scale factors (`PtResolution` + `ScaleFactor` from `jet_jerc.json.gz`) using the official [hybrid smearing method](https://cms-jme-jerc.docs.cern.ch/application/jer/#stochastic-smearing):
- **Matched jets** ($\Delta R(\text{reco}, \text{gen}) < R/2$ and $|p_{\mathrm{T}}^{\mathrm{reco}} - p_{\mathrm{T}}^{\mathrm{gen}}| < 3 \sigma_{\mathrm{JER}} p_{\mathrm{T}}^{\mathrm{reco}}$): deterministic rescaling of $(p_{\mathrm{T}}^{\mathrm{reco}} - p_{\mathrm{T}}^{\mathrm{gen}})$ by the data/MC scale factor $s_{\mathrm{JER}}$.
- **Unmatched jets**: stochastic Gaussian smearing with width $\sqrt{\max(s_{\mathrm{JER}}^2 - 1, 0)}\,\sigma_{\mathrm{JER}}$.

:::::::::::::::::::::::::::::::::::::: checklist

### Switch to Notebook — Exercise 2.4: Jet Energy Resolution

- **Notebook**: `notebooks/Jet_Energy_Corrections.ipynb`
- **Section**: Complete **Exercise 2.4: Jet Energy Resolution**.
- **What to inspect**: Compare the response width and `pt_jer_up` / `pt_jer_down` variations after hybrid JER smearing.
- **When done**: Return here for **Discussion 2.3**.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: discussion

### Discussion 2.3

Look at the **dijet invariant mass ($m_{jj}$) and jet response width** plot you just generated in Exercise 2.4 (comparing `Uncorrected`, `JEC only`, `JEC + JER`, and `JER Up/Down`):

1. How does applying **JEC** shift the dijet invariant mass distribution compared to `Uncorrected`?
2. How does **JER smearing** affect the width of the response distribution and the `Up`/`Down` envelope?
3. Why must JER smearing be applied to **MC only** and never to collision data?

::::::::::::::::::::::::::::::::::::::

---

## 5. Jet $p_{\mathrm{T}}$ Regression (Optional Take-Home Bonus)

Modern CMS analyses also explore ML-based **jet $p_{\mathrm{T}}$ regressions** (`UParT`, `ParticleNet`), which use constituent-level observables to improve resolution—especially for $b/c$-jets where neutrinos escape detection. Because the regressed $p_{\mathrm{T}}$ shifts the raw scale, it requires its own dedicated JEC file (`...UParTRegression`). See the [JES raw jet kinematics](https://cms-jme-jerc.docs.cern.ch/application/jes/#raw-jet-kinematics) and [Experimental JECs](https://cms-jme-jerc.docs.cern.ch/exp_jec/) pages for details.

:::::::::::::::::::::::::::::::::::::: checklist

### Switch to Notebook — Exercise 2.5 (Optional Bonus): Jet $p_{\mathrm{T}}$ Regression

- **Notebook**: `notebooks/Jet_Energy_Corrections.ipynb` *(or `solutions/Jet_Energy_Corrections_solutions.ipynb`)*
- **Section**: **Exercise 2.5 (Optional Bonus): Jet pT Regression** — skip during the live session if short on time and revisit at home.

::::::::::::::::::::::::::::::::::::::

---

:::::::::::::::::::::::::::::::::::::: callout

### Standard Run 3 Analysis Jet Recipe (Cheat Sheet)

Putting Episodes 1 and 2 together, here is the standard order of operations for AK4 PUPPI jets in any Run 3 CMS analysis:

1. **Jet ID**: Apply `AK4PUPPI_Tight` via `correctionlib` (`jetid.json.gz`).
2. **Jet Veto Maps**: Mask dead/hot $(\eta, \phi)$ zones via `jetvetomaps.json.gz` (veto jet or event).
3. **JEC**: Undo NanoAOD `rawFactor` and apply the latest `L1L2L3Res` JECs (`jet_jerc.json.gz`, using Data vs. MC tags).
4. **JER Smearing (MC only)**: Apply hybrid JER smearing + JEC/JER systematic shifts.
5. **Kinematic Cuts & Overlap Removal**: Apply analysis $p_{\mathrm{T}}$, $|\eta|$ cuts and remove jets within $\Delta R < 0.4$ of selected leptons/photons.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: keypoints

- Run 3 PUPPI jets do not require L1 pileup offset subtraction; MC uses `L2Relative + L3Absolute` + JER smearing + systematics, while Data uses `L2L3Residual`.
- Always uncorrect NanoAOD jets via `rawFactor` before applying updated `correctionlib` JECs.
- Multi-year analyses should use **regrouped** JEC uncertainty sources rather than a single `Total` source.

::::::::::::::::::::::::::::::::::::::::::::::::

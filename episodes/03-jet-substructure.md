---
title: "Jet Substructure & Boosted Object Tagging"
teaching: 20
exercises: 20
---

:::::::::::::::::::::::::::::::::::::: questions

- Why do boosted heavy particles ($W$, $Z$, $H$, top) merge into a single large-radius jet?
- How do grooming (SoftDrop) and substructure variables ($\tau_{21}$, $\tau_{32}$) work, and why do modern CMS analyses use ML taggers like `GloParT`?
- What is **mass sculpting**, how do we read a **ROC curve**, and why do ML taggers need data/MC scale factors?

::::::::::::::::::::::::::::::::::::::::::::::::

::::::::::::::::::::::::::::::::::::: objectives

- Understand boosted kinematics ($\Delta R \sim 2m / p_{\mathrm{T}}$) and AK8 PUPPI jets (`events.FatJet`).
- Compare groomed SoftDrop mass (`msoftdrop`) and $N$-subjettiness ($\tau_{21}, \tau_{32}$) across QCD, $W/Z$, $H$, and $t\bar{t}$ samples.
- Evaluate modern ML taggers (`globalParT3_WvsQCD` vs. `globalParT3_withMassWvsQCD`) using **ROC curves** and understand **mass sculpting** and **tagger calibration**.

::::::::::::::::::::::::::::::::::::::::::::::::

## 1. Boosted Objects & Jet Mass

When a heavy Standard Model particle ($W$, $Z$, $H$, or top quark) is produced with large transverse momentum ($p_{\mathrm{T}} \gg m$), its hadronic decay products are Lorentz-boosted into a narrow cone with angular separation:

$$\Delta R \sim \frac{2m}{p_{\mathrm{T}}}$$

For $R = 0.8$ (**AK8**, `events.FatJet` in NanoAOD), the decay products merge into a **single large-radius jet** above $p_{\mathrm{T}} \sim 200$ GeV for $W/Z/H$ bosons and $p_{\mathrm{T}} \sim 400$ GeV for top quarks.

<img src="fig/episode4/boosted_top.svg" alt="Resolved vs boosted top quark decay" style="width:70%">

Unlike heavy-particle jets (whose mass peaks near $m_W, m_Z, m_H, m_t$), QCD quark/gluon jets acquire mass from parton showering that grows with $p_{\mathrm{T}}$ and $R$:

$$\langle M^2 \rangle \propto \alpha_s\, p_{\mathrm{T}}^2 R^2$$

:::::::::::::::::::::::::::::::::::::: checklist

### Switch to Notebook — Exercise 3.1: AK8 Jet Mass

- **Notebook**: `notebooks/Jet_Substructure.ipynb`
- **Section**: Run the setup cells and **Exercise 3.1: Jet Mass** (comparing `QCD`, `ttbar`, `Zjets`, `Higgs`, and `RSGluon` AK8 jets).
- **What to inspect**: Compare the ungroomed `FatJet.mass` distributions across the five samples.
- **When done**: Return here for **Challenge 3.1**.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

### Challenge 3.1

Looking at Exercise 3.1, can you cleanly separate boosted $W/Z/H/t$ jets from QCD multijet background using a cut on ungroomed `FatJet.mass` alone? Why or why not?

:::::::::::::::::::::::: solution

### Solution 3.1

No—soft, wide-angle radiation and pileup smear the heavy-particle mass peaks and push the QCD jet mass tail into the $80\text{–}175$ GeV window. We need **grooming** and **internal substructure / ML taggers**.

::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::

---

## 2. Grooming (SoftDrop) & Classical Substructure Intuition

CMS uses **SoftDrop** grooming by default (`FatJet.msoftdrop` in NanoAOD). SoftDrop recursively declusters the jet and removes soft, wide-angle branches failing:

$$\frac{\min(p_{\mathrm{T}1}, p_{\mathrm{T}2})}{p_{\mathrm{T}1} + p_{\mathrm{T}2}} > z_{\mathrm{cut}} \left(\frac{\Delta R_{12}}{R_0}\right)^\beta$$

with standard CMS parameters $z_{\mathrm{cut}} = 0.1, \beta = 0$ (as $\beta \to \infty$, no grooming is applied). Removing soft wide-angle radiation sharpens the $W/Z/H/t$ mass peaks and pushes QCD jets down toward low mass:

<img src="fig/episode4/grooming_comparison.svg" alt="Comparison of jet mass before and after grooming" style="width:65%">

To probe how many hard "prongs" sit inside the AK8 jet, classical analyses use **$N$-subjettiness** ratios ($\tau_{21} = \tau_2/\tau_1$ for 2-prong $W/Z/H \to q\bar{q}$ vs. 1-prong QCD; $\tau_{32} = \tau_3/\tau_2$ for 3-prong $t \to bq\bar{q}$) and energy correlation functions ($N_2$). Smaller $\tau_{21}$ (or $\tau_{32}$) indicates a more 2-prong (or 3-prong) jet.

:::::::::::::::::::::::::::::::::::::: checklist

### Switch to Notebook — Exercise 3.2: SoftDrop Mass & $N$-Subjettiness

- **Notebook**: `notebooks/Jet_Substructure.ipynb`
- **Section**: Run **Exercise 3.2: Jet Grooming algorithms** (comparing `msoftdrop`, `tau21`, and `tau32`).
- **What to inspect**: Notice the two mass peaks in `ttbar` ($W$ at ~80 GeV and top at ~172 GeV) and how $\tau_{21}$ / $\tau_{32}$ separate signal from QCD.
- **When done**: Return here for **Discussion 3.1**.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: discussion

### Discussion 3.1

In Exercise 3.2, why does the `ttbar` sample show **two** peaks in `FatJet.msoftdrop`?

::::::::::::::::::::::::::::::::::::::

---

## 3. Modern ML Taggers, ROC Curves & Mass Sculpting

In Run 3 CMS analyses, raw $\tau_{21}$ / $\tau_{32}$ cuts have largely been replaced by deep-learning taggers trained on PF candidates and secondary vertices—most notably **ParticleNet** and **GlobalParT (`globalParT3_*`)** in NanoAODv15.

<img src="fig/episode3/GloParT_perf.png" alt="GloParT performance comparison" style="width:65%">

Three concepts are essential when using ML taggers in your analysis:

1. **ROC Curves & Working Points**: To compare taggers fairly, plot **signal efficiency** ($\varepsilon_{\text{sig}}$) versus **background mistag rate** ($\varepsilon_{\text{bkg}}$, usually on a log y-axis) across all threshold cuts. A better tagger achieves a *lower* QCD mistag rate for the *same* signal efficiency. Analyses choose discrete **working points** (Loose, Medium, Tight) based on target mistag rates (e.g., 1% or 0.5% QCD mistag).
2. **Mass-Correlated vs. Mass-Decorrelated (Mass Sculpting)**:
   - A **mass-correlated** tagger (`globalParT3_withMassWvsQCD`) uses jet mass information directly: it achieves higher rejection, **but sculpts the QCD `msoftdrop` background into a fake peak near $m_W$**. That breaks analyses that fit a smooth sideband background in `msoftdrop`.
   - A **mass-decorrelated** tagger (`globalParT3_WvsQCD`) is trained so its score is independent of jet mass, preserving a smooth QCD mass spectrum.
3. **Tagger Calibration (Scale Factors)**: Because ML taggers use fine detector features, MC efficiency often differs slightly from collision data. CMS measures data/MC **Scale Factors (SFs)** in control regions ($t\bar{t}$ for $W$/top, $Z(\to b\bar{b})+\text{jet}$ / $g\to b\bar{b}$ for $H\to b\bar{b}$) that you must apply as event weights in MC.

:::::::::::::::::::::::::::::::::::::: checklist

### Switch to Notebook — Exercise 3.3: ML Taggers, ROC Curves & Mass Sculpting

- **Notebook**: `notebooks/Jet_Substructure.ipynb`
- **Section**: Run **Exercise 3.3: Taggers, ROC Curves & Mass Sculpting**.
- **What to inspect**:
  1. Compare the **ROC curve** of classical $\tau_{21}$ vs. `globalParT3_WvsQCD` vs. `globalParT3_withMassWvsQCD`.
  2. Watch what happens to the QCD `msoftdrop` distribution as you tighten the cut on the mass-decorrelated vs. mass-correlated tagger.
- **When done**: Return here for **Challenge 3.2**.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

### Challenge 3.2

1. Why do we use a $t\bar{t}$ (`TTto4Q`) sample to study $W$-tagging in Exercise 3.3?
2. When is **mass sculpting** dangerous for an analysis, and when might a mass-correlated tagger still be acceptable?

:::::::::::::::::::::::: solution

### Solution 3.2

1. Hadronic top decays ($t \to bW \to bq\bar{q}$) produce real boosted $W$ bosons, providing a clean, abundant $W$-jet benchmark (and the same topology CMS uses to measure $W$-tagging scale factors in data!).
2. Mass sculpting is dangerous whenever your analysis estimates the QCD background from **mass sidebands** or a **bump hunt** in `msoftdrop`. If your background is estimated independently (e.g., from MC or orthogonal control regions without fitting `msoftdrop`), a mass-correlated tagger can be acceptable.

::::::::::::::::::::::::
::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: keypoints

- Boosted heavy particles ($W/Z/H/t$) merge into a single AK8 jet (`FatJet`) when $p_{\mathrm{T}} \gtrsim 2m / R$.
- SoftDrop grooming (`msoftdrop`) removes soft wide-angle radiation to sharpen heavy-particle mass peaks.
- Modern ML taggers (`GloParT`, `ParticleNet`) outperform classical substructure ratios ($\tau_{21}$, $\tau_{32}$) by orders of magnitude on ROC curves, but require choosing between mass-decorrelated vs. mass-correlated working points and applying data/MC scale factors.

::::::::::::::::::::::::::::::::::::::::::::::::

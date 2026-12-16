---
title: "Jet energy corrections and resolution"
teaching: 20
exercises: 10
---

:::::::::::::::::::::::::::::::::::::: questions

- What are jet energy correction?
- What is jet energy resolution?

::::::::::::::::::::::::::::::::::::::::::::::::

::::::::::::::::::::::::::::::::::::: objectives

- Learn about how we calibrate jets in CMS.
- Learn about the resolution of the jets and its effect.

::::::::::::::::::::::::::::::::::::::::::::::::

## Jet Energy Corrections

<img src="fig/episode3/jet_gen_pf.png" alt="" style="width:50%">
<img src="fig/episode3/jet_jes_jer.png" alt="" style="width:30%">

Let's define the jet pt response $R$ as the ratio between the _measured_ and the _true_ pt of a jet
from simulation. 
We expect the average response to differ from unity due to various reasons: 
- pileup adding energy
- non-linear calorimeter response
- tracking inefficiency
- inefficiencies in particle flow reconstruction: misidentification, hadron calibration

__Jet energy corrections (JEC)__ corrects reconstructed jets (on average) back to particle level.
This is done against many useful metrics, like $p_T^{gen}$, $\eta$, area, pileup. CMS uses a
_factorized approach to JECs_:

<img src="fig/episode3/Run2-JERC.png" alt="" style="width:80%">

 * __Pileup corrections__: to correct for offset energy (noPU vs. PU jet matching). This is usually called L1FastJet.
 * __MC-truth corrections__: Correction to particle level jet vs. 𝑝𝑇 and η from simulation. Historically called as L2Relative and L3Absolute, or L2L3 together.
 * __L2L3Residuals__: Only for data: Small residual corrections (Pileup/relative and absolute) to correct for differences between data and simulation.

<img src="fig/episode3/l1l2_jecs.svg" alt="" style="width:70%">

### Jet energy scale determination in data

<img src="fig/episode3/jes_data1.png" alt="" style="width:70%">

<img src="fig/episode3/jes_data2.png" alt="" style="width:70%">

:::::::::::::::::::::::::::::::::::::: callout

## Reminder for PUPPI jets

Pileup Per Particle Identification (PUPPI) jets do not need the L1 Pileup corrections. Starting Run 3, PUPPI jets are the primary jet collection. In Run 2, the default jet collection used Charged Hadron Subtraction (CHS).

![Run 3 JERC chain](fig/episode3/Run3-JERC.png){alt='Run 3 JERC workflow'}

::::::::::::::::::::::::::::::::::::::

### Exercise 2.1

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part open the notebook called `Jet_Energy_Corrections.ipynb` and run the Exercise 2.1

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: discussion

## Discussion 2.1
After running Exercise 2.1 of the notebook, were you expecting differences between these two
distributions? Do you think the differences are large or small?

::::::::::::::::::::::::::::::::::::::

After running the Exercise 2.1 of the notebook, we can notice that the $p_{\mathrm{T}}$ distributions disagree quite a bit between the GenJets and PFJets. We need to apply the *jet energy corrections* (JECs), a sequence of corrections that address non-uniform responses in $p_{\mathrm{T}}$ and $\eta$, as well as an average correction for pileup. The JECs are often updated fairly late in the analysis cycle, simply due to the fact that the JEC experts start deriving the JECs at the same time the analyzers start developing their analyses. For this reason, it is imperative for analyzers to maintain flexibility in the JEC, and the software reflects this. 

For more information and technical details on the jet energy scale calibration in CMS, look at the following link: [https://cms-jme-jerc.docs.cern.ch/](https://cms-jme-jerc.docs.cern.ch/). 

### Exercise 2.2

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part open the notebook called `Jet_Energy_Corrections.ipynb` and run the Exercise 2.2

::::::::::::::::::::::::::::::::::::::

It is possible to run the JEC software "on the fly" after you've done your heavy processing (Ntuple creation, skimming, etc). 
We will now show one example on how this is done using the latest `correctionlib` package and the JME `json-pog` in the Exercise 2.2.


:::::::::::::::::::::::::::::::::::::: callout

## json-pog and correctionlib

Currently CMS and the jetMET POG is supporting the use of the so-called `json-pog` with the
`correctionlib` python package, in a way to make the implementation of corrections more uniform. 

Specifically JECs were delivered in the past in a zip file containing txt files where the users could
find the corrections. The `json-pog` makes this process more generic between CMS POGs, and the
correctionlib makes the implementation of this corrections also more generic. 

More about `json-pog` in the [jsonpog-integration repository](https://gitlab.cern.ch/cms-nanoAOD/jsonpog-integration) and the [CMS JME corrections documentation](https://cms-analysis-corrections.docs.cern.ch/corrections/JME/).
The documentation for correctionlib can be found on the [correctionlib documentation site](https://cms-nanoaod.github.io/correctionlib/).

::::::::::::::::::::::::::::::::::::::

In the notebook, using the json-pog and the correctionlib package, you find the following lines:
~~~
jerc_file = '/cvmfs/cms-griddata.cern.ch/cat/metadata/JME/Run3-24CDEReprocessingFGHIPrompt-Summer24-NanoAODv15/2026-07-16/jet_jerc.json.gz'
jerc_corr = correctionlib.CorrectionSet.from_file(jerc_file)

corr = jerc_corr.compound["Summer24Prompt24_V5_MC_L1L2L3Res_AK4PFPuppi"]
~~~

where the string `Summer24Prompt24_V5_MC_L1L2L3Res_AK4PFPuppi` contains the jetMET nomenclature for
labeling the JECs. In this example:
 - `Summer24Prompt24_V5_MC` corresponds to the JECs campaing; including data processing campaign, JEC version, and if is MC or DATA.
 - `L1L2L3Res` is the JEC type. In this case corresponds to the set of `L1FastJet`, `L2Relative`, `L2L3Residual`, `L3Absolute`
 - `AK4PFPuppi` is the type of jet: ak4 pfjet using PUPPI as a pileup removal algorithm.

To find which correction file and tag to use for a given year, check the [Jet Energy Scale Recommendations](https://cms-jme-jerc.docs.cern.ch/recommendations/jes/).

:::::::::::::::::::::::::::::::::::::: discussion

## Discussion 2.2
After running Exercise 2.2 of the notebook, how big is the difference in pt for corrected and
uncorrected jets? Do you think it is larger at low or high pt?

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: discussion

## Discussion 2.3 
Why do we need to calibrate jet energy? Why is "jet response" not equal to 1? Can you think of a physics process in nature that can help us calibrate the jet response to 1?

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: discussion

## Discussion 2.4
The amount of material in front of the CMS calorimeter varies by $\eta$. Therefore, the calorimeter response to jet is also a function of jet $\eta$. Can you think of a physics process in nature that can help us calibrate the jet response in $\eta$ to be uniform ?

::::::::::::::::::::::::::::::::::::::

## JEC Uncertainties

Since we've applied the JEC corrections to the distributions, we should also assign a systematic uncertainty to the procedure. The procedure is explained on the [JEC Uncertainty Sources documentation page](https://cms-jme-jerc.docs.cern.ch/application/jec_uncertainty_sources), and this is part of Exercise 2.3 of the notebook.

### Exercise 2.3

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part open the notebook called `Jet_Energy_Corrections.ipynb` and run the Exercise 2.3.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

## Question 2.1
After running the Exercise 2.3 of the notebook, does the result make sense? Is the nominal histogram always between the up and down variations, and should it be?

::::::::::::::::::::::::::::::::::::::

## Jet Energy Resolution

Jets are stochastic objects. The content of jets fluctuates quite a lot, and the content also depends on what actually caused the jet (uds quarks, gluons, etc). In addition, there are experimental limitations to the measurement of jets. Both of these aspects limit the accuracy to which we can measure the 4-momentum of a jet. The way to quantify our accuracy of measuring jet energy is called the jet energy resolution (JER). If you have a group of single pions that have the same energy, the energy measured by CMS will not be exactly the same every time, but will typically follow a (roughly) Gaussian distribution with a mean and a width. The mean is corrected using the jet energy corrections. It is impossible to "correct" for all resolution effects on a jet-by-jet basis, although regression techniques can account for many effects.

As such, there will always be some experimental and theoretical uncertainty in the jet energy measurement, and this is seen as non-zero jet energy resolution. There is also other jet-related resolutions such as jet angular resolution and jet mass resolution, but JER is what we most often have to deal with.
Jets measured from data have typically worse resolution than simulated jets. Because of this, it is important to 'smear' the MC jets with jet energy resolution (JER) scale factors, so that measured and simulated jets are on equal footing in analyses. We will demonstrate how to apply the JER scale factors, since that is applicable for all analyses that use jets.

More information can be found at the [jet resolution guide](https://cms-jme-jerc.docs.cern.ch/application/jer/#stochastic-smearing). 

The resolution is measured in data for different eta bins, and was approximately 10% with a 10% uncertainty for 7 TeV and 8 TeV data. For precision, it is important to use the correctly measured resolutions, but a reasonable calculation is to assume a flat 10% uncertainty for simplicity.

### Exercise 2.4

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part open the notebook called `Jet_Energy_Corrections.ipynb` and run the Exercise 2.4.

::::::::::::::::::::::::::::::::::::::

In the notebook we apply JER directly with `correctionlib`, using the same `jet_jerc.json.gz`
json-pog file as for the JECs above. The resolution and scale factor are stored as separate
*simple* corrections, e.g. `Summer24Prompt24_JRV2_MC_PtResolution_AK4PFPuppi` and
`Summer24Prompt24_JRV2_MC_ScaleFactor_AK4PFPuppi`, and are combined following the official
hybrid smearing method (deterministic rescaling for jets with a close gen match, stochastic
Gaussian smearing otherwise).


:::::::::::::::::::::::::::::::::::::: discussion

## Discussion 2.5

Let's look at a simple dijet resonance peak shown below. 

<img src="fig/episode3/JER_RSplot.png" alt="Jet Resolution plot for a dijet resonance analysis." width="400px" />

It corresponds to a dijet resonance peaks analysis. The plot was produced an MC sample of Randall-Sundrum gravitons (RSGs) with m=3 TeV decaying to two quarks. The resulting signature is two high-$p_{\mathrm{T}}$ jets, with a truth-level invariant mass of 3 TeV.

Can you see the effect the correction and the smearing has?

::::::::::::::::::::::::::::::::::::::

## Jet pT Regression (Bonus)

So far every correction applied above is a classical analytic JEC, derived from dijet/Z+jet/γ+jet
balance and parameterized in pt, eta, area and pileup. Modern CMS analyses increasingly also use
machine-learning based **jet pT regressions** (`ParticleNet`, `UParT`, ...), trained directly on
low-level jet and PF-candidate observables to predict a jet's true pT. These regressions can
outperform standard JECs, especially for heavy-flavor jets where semi-leptonic b/c-hadron decays
carry away momentum in an undetected neutrino.

The regression is stored in NanoAOD as a **multiplicative correction on the raw jet momentum**.
Two variants exist:
 - `UParTAK4RegPtRawCorr`: regression **without** neutrino recovery.
 - `UParTAK4RegPtRawCorrNeutrino`: regression **with** the recovery of the escaped neutrino energy.

Once the regression is applied, **the regressed pt plays the role of a new "raw" pt**: it differs
substantially from the standard raw jet pt, so it needs its *own* dedicated JEC — a separate
correction file, with tag names ending in `...UParTRegression`, e.g.
`Summer24Prompt24_V5_MC_L1L2L3Res_AK4PFPuppiUParTRegression`.

See the official documentation on raw jet kinematics and how regressions fit into the
[JES application recipe](https://cms-jme-jerc.docs.cern.ch/application/jes/#raw-jet-kinematics),
and the [Experimental JECs page](https://cms-jme-jerc.docs.cern.ch/exp_jec/) for which corrections
should be applied to the regressed pT.

### Exercise 2.5 (Bonus Exercise for motivated students)

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part open the notebook called `Jet_Energy_Corrections.ipynb` and run the Exercise 2.5 (Bonus Exercise for motivated students).

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: discussion

## Discussion 2.6
Compare the response (and its width) for the uncorrected, JEC-only, JEC+JER, and
regressed+JEC+JER jets. Which one is closest to 1, and which has the smallest spread? Does
this match what you'd expect from a per-jet ML-based correction versus an average, analytic one?

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: keypoints

- The energy of jets in data and simulations is different, for many reasons, and in CMS we calibrate them in a series of steps.
- Jets are stochastic objects which its content fluctuates a lot. We measure the jet energy resolution to mitigate this effects.

::::::::::::::::::::::::::::::::::::::::::::::::


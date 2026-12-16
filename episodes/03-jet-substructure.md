---
title: "Jet Substructure"
teaching: 20
exercises: 10
---

:::::::::::::::::::::::::::::::::::::: questions

- What is jet substructure?
- How to distinguished jets originating from heavy particles (W/Top/Higgs etc.)?

::::::::::::::::::::::::::::::::::::::::::::::::

::::::::::::::::::::::::::::::::::::: objectives

- Learn about high pt AK8 jets (FatJet collection in Nano)
- Learn about the different substructure variables and taggers
- Learn ways to identify boosted W and top quarks

::::::::::::::::::::::::::::::::::::::::::::::::

## What is a jet? 

In the previous episodes we discussed that the jet is a physical object representing the
hadronization of quarks and gluons. Perhaps we have encounter that a jet can be formed from random
noise or pileup particles in our detectors, not necessarily coming from hard scattered quarks and
gluons, but jets can be so much more:

<img src="fig/episode4/jet_types.svg" alt="" style="width:70%">

The internal structure of the jet constituents help us to understand their origin.

<img src="fig/episode4/jet_substructure.svg" alt="" style="width:50%">

## Boosted Objects

Heavy particles which are created not at rest but with some momentum are referred as boosted
objects. Let's analyze the example of a top quark. If the top quarks are boosted, e.g. when coming from a new massive particle, what happens?. Hadronic decay products collimate so then they can be reconstructed in the same final-state object! This allows for simpler analysis, since the top that usually decays to a combination of 3 different quarks is now represented by a single object – an AK8 jet in our case.

<img src="fig/episode4/boosted_top.svg" alt="" style="width:70%">

<img src="fig/episode4/examples_of_boostedjets.svg" alt="" style="width:70%">

## Jet mass

QCD jet mass is a perturbative quantity. From the initial (almost) massless partons, pQCD gives rise to a jet mass of order:

$$\left< M^2 \right> \simeq C \cdot \frac{\alpha^2}{\pi} p_T^2 R^2$$

Jet mass is proportional to R and pT. C is a form factor related to originating parton and clustering algorithm. For non-cone algorithms:

$$\left< M^2 \right> \simeq a \times \alpha_S p^2_T R^2$$

where $a$ is 0.16 for quarks and 0.37 for gluons. For heavy objects, the LO mass scale is the heavy object mass. 

The mass of QCD jets changes as a function of momentum, but the mass of heavy particle jets is relatively stable. The distance between the decay products of a heavy particle with mass $m$ and transverse momentum $p_T$ follow the following relation:

$$\Delta R \sim \frac{2m}{p_T}$$

This motivates the choice of jet cone size for boosted analyses. CMS uses R = 0.8 for heavy object reconstruction, while ATLAS has R = 1.0, and using R = 1.5 is being explored to reach lower $p_T$ boosted objects. Cone size R = 0.8 corresponds to merged W/Z at $p_T$ ~200 GeV and merged top at ~400 GeV.

<img src="fig/episode4/jet_mass.png" alt="" style="width:40%">

### Rho parameter

A useful variable for analyzing jets produced in QCD interactions is the QCD scaling parameter $\rho$, defined as:

$\rho=\log(m^2/(p_{\mathrm{T}}R)^2)$.

(Sometimes $\rho$ is defined without the log). A feature of this variable is that QCD jet mass grows with $p_{\mathrm{T}}$, i.e. the two quantities are strongly correlated, while $\rho$ is much less correlated with $p_{\mathrm{T}}$.

<img src="fig/episode4/rho.png" alt="" style="width:40%">

### Exercise 3.1

We can use jet mass to distinguish our boosted W and top jets from QCD. Let's compare the AK8 jet mass of the boosted top quarks from the RS KK sample and the jets from the QCD sample. Let's also look at the and the softdrop groomed jet mass and compare that to the standard jet mass.

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part, open the notebook called `Jet_Substructure.ipynb` and run Exercise 3.1.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

## Question 3.1

Do you think that by placing a cut on the jet mass alone you can identify boosted heavy particle jets?

::::::::::::::::::::::::::::::::::::::

## Jet Substructure

Because boosted jets represent the hadronic products of a heavy particle produced with high momentum, some tools have been developed to study the internal structure of these jets. This topic is usually called Jet Substructure.

Jet substructure algorithms can be divided into three main tools:
 * **grooming algorithms** attempt to reduce the impact of *soft* contributions to clustering sequence by adding some other criteria. Examples of these algorithms are softdrop, trimming, pruning.
 * **subtructure variables** are observables utilize the contents of a jet or the clustering sequence to describe the jets evolution and properties. Examples of these variables are N-subjettiness or energy correlation functions.
 * **ML taggers** are algorithms that attempt to identify the origin of a boosted jet. Currently taggers are based on sophisticated machine-learning techniques which try to use as much information as possible in order to be as efficient as possible. Examples of these taggers in CMS are ParticleNet (AK4 & AK8), GloParT (AK8), and UParT (AK4).

For further reading, several measurements have been performed about jet substructure:
 * [Studies of jet mass in dijet and W/Z+jet events](https://arxiv.org/abs/1303.4811) (CMS).
 * [Jet mass and substructure of inclusive jets in sqrt(s) = 7 TeV pp collisions with the ATLAS experiment](https://arxiv.org/abs/1203.4606) (ATLAS).
 * [Theory slides (Marzani)](https://www.hri.res.in/~sangam/sangam18/talks/Marzani-2.pdf)
 * [More theory slides (Manchester)](https://indico.hep.manchester.ac.uk/getFile.py/access?contribId=14&resId=0&materialId=slides&confId=4413)
 * [Talk from Phil Harris](https://web.pa.msu.edu/seminars/hep_seminars/abstracts/2018/Harris-HEPSeminar-Slides-4172018.pdf) on searching for boosted $W$ bosons.


### Jet Grooming Algorithms

There has been many different approaches to jet grooming during the years. The standard idea is to remove soft and wide-angle radiation from within the jet, then recluster with smaller R, remove subjets and then remove constituents during clustering.

The next cartoon provides a good summary of all these algorithms:

<img src="fig/episode4/grooming.png" alt="" style="width:40%">

The softdrop algorithm is the one chosen at CMS by default. Softdrop recursively decluster a jet and remove the softer component unless the soft drop condition is
satisfied.

<img src="fig/episode4/softdrop.png" alt="" style="width:70%">

Soft wide angle radiation fails the condition:
 * As $z_{cut}$ increases, then more aggressive grooming
 * As $\beta$ decreases, then more aggressive grooming

Example (zcut = 0.1) :
 * If $\beta =0$,  remove softer subjet if pT fraction < 0.1 (~equivalent to MMDT)
 * If $\beta > 0$,  remove softer subjet if pT fraction < x, where x increases with ΔR and has maximum value 0.1 
 * If $\beta \lim \infty$ no grooming
 * If $\beta <0$ soft drop becomes a tagger instead of a groomer (finds jets with hard, large angle subjets)

Jet grooming algorithms dramatically improves the separation of QCD and top quark jets. Merged top quarks can be identified with a window around the top quark mass.

<img src="fig/episode4/grooming_comparison.svg" alt="" style="width:70%">

### Exercise 3.2

In this part of the tutorial, we will compare different substructure algorithms as well as some usually substructure variables.

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part, open the notebook called `Jet_Substructure.ipynb` and run Exercise 3.2.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

## Question 3.3
Look at the histograms produced in Exercise 3.2. You should see two peaks for both of the mass algorithms What do these correspond to?

::::::::::::::::::::::::::::::::::::::

### Substructure variables

Knowing how many final state objects to expect from these decays we can look inside the jet for the expected substructure:
 * Top decays →  3 subjets
 * W/Z/H decays → 2 subjets

A quantity called N-subjettiness is a measure of how consistent a jet is with a hypothesized number of subjets. N-subjetiness is defined as:

$$\tau_N = \frac{1}{\sum_i P_{T,i} \cdot R} \sum_i p_{T,i} \cdot min ( \Delta R_{1,i}, ... \Delta R_{N,i} )$$

The variable $\tau_N$ gives a sense of how many N prongs or cores can be find inside the jet. It is known that the N-subjettiness variables itself ($\tau_{N}$) do not provide good discrimination power, but its ratios do. Then, a $\tau_{MN} = \dfrac{\tau_M}{\tau_N}$ basically tests if the jet is more M-prong compared to N-prong. For instance, we expect 2 prongs for boosted jets originated from hadronic Ws, while we expect 1 prongs for high-pt jets from QCD multijet processes. The most common N-subjettiness ratios are $\tau_{21}$ and $\tau_{32}$. 

<img src="fig/episode4/nsubjettiness.png" alt="" style="width:70%">

Another subtructure variable commonly used is the energy correlation function $N2$. Similarly than $\tau_{21}$, $N2$ tests if the boosted jet is compatible with a 2-prong jet hypothesis.

<img src="fig/episode4/energy_correlations.svg" alt="" style="width:70%">

Substructure variables were more prominent heavy object taggers before the evolution of ML algorithms for jet tagging. Nowadays they are a way to study the QCD structure of jets and for example jet modelling in parton showers and hadronization.

## Machine learning taggers

In this part of the tutorial, we will look at how different ML algorithms can be used to identify jets originating from boosted heavy particles. Specifically, we'll see how these identification tools are used to separate these boosted jets from those originating from Standard Model QCD, a dominant process at the LHC.

W/Top tagging was one of the first places where ML was adopted in CMS. We have studied several of these algorithms (JME-18-002), being "DeepAK8/ParticleNet" the most used within CMS during Run 2, and with more focus being shifted to using GloParT for Run 3. 

<img src="fig/episode4/mltagging.svg" alt="" style="width:70%">

An important aspect of ML jet tagging is if the information of mass is passed to the tagger. Taggers that are aware of mass often give better performance, but this can also cause "mass sculpting" which is an effect that causes the background (QCD) jet masses start to add up in the mass region of the tagged heavy particle.

<img src="fig/episode3/GloParT_perf.png" alt="" style="width:70%">

### Exercise 3.3

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part, open the notebook called `Jet_Substructure.ipynb` and run Exercise 3.3.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

## Question 3.7

Why can we use a ttbar sample to talk about W-tagging?

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

## Question 3.8
Why would you care about adding background events near the peak of your heavy object? In which cases could this not matter?

::::::::::::::::::::::::::::::::::::::

### Exercise 3.4

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part, open the notebook called `Jet_Substructure.ipynb` and run Exercise 3.4.

::::::::::::::::::::::::::::::::::::::

### Go Further

 * You can learn more about jet grooming from the jet substructure exercise and PUPPI from the pileup mitigation exercise.
 * We briefly mentioned that you can combine variables for even better discrimination. In CMS, we do this to build our jet taggers. For the simple taggers, we often combine cuts on jet substructure variables and jet mass. The more sophisticated taggers, which are used more and more widely within CMS, use deep neural networks. To learn about building a machine learning tagger, check out the [machine learning short exercise](https://gitlab.cern.ch/cmsdas-cern-2024/short-ex-mlg).
 * An important part of jet tagging and mass performance is to calibrate the simulation to match the measured data. A tagger that is trained and evaluated on simulation practically always requires calibration and groups like BTV and JMAR provide corrections to the most common tagging scenarios
 * A more in-depth analysis of the substructure of jets requires lower level MiniAOD level input and the jet clustering library FastJet

:::::::::::::::::::::::::::::::::::::: keypoints

- Jet substructure is the field study the internal structure of high pt jets, usually clustered with a bigger jet radius (R=0.8).
- Grooming algorithms like softdrop, and substructure variables like the N-subjettiness ratio help us to identify the origin of these jets.
- Over the years more state-of-the-art taggers involving ML have been implemented in CMS. Those help us identify more effectively boosted jets.

::::::::::::::::::::::::::::::::::::::::::::::::


---
title: "Pileup and Pileup Reweighting (Extra, Offline Study)"
teaching: 40
exercises: 20
---

:::::::::::::::::::::::::::::::::::::: questions

- What is pileup and how does it affect jets?
- How does pileup reweighting match MC to collision data?

::::::::::::::::::::::::::::::::::::::::::::::::

::::::::::::::::::::::::::::::::::::: objectives

- Learn about pileup mitigation techniques used at CMS (CHS vs. PUPPI).
- Learn how to apply LUM POG pileup reweighting with `correctionlib` (see Episode 1 for mandatory Jet ID).

::::::::::::::::::::::::::::::::::::::::::::::::

## What is pileup?

<img src="fig/episode2/pileup_elephants.jpg" alt="" style="width:30%">

The additional interactions that occur in each bunch crossing because the instantaneous bunch-by-bunch luminosity is very high. Here _additional_ implies that there is a hard-scatter interaction that has caused the event to fire the trigger. The total inelastic cross section is approximately 80mb, so if the luminosity per crossing is of the order 80mb-1 you will get one interaction per crossing, on average.

<img src="fig/episode2/pileup_allYears.png" alt="" style="width:50%">

<img src="fig/episode2/cms_pileup_picture.png" alt="" style="width:50%">

## Types of pileup

We can define two types of pileup:

 * In-time pileup: the interactions which occur in the bunch crossing that fired the trigger
 * Out-of-time pileup: the interactions which occur in the bunch crossings which precede or follow the one which fired the trigger

We need to simulate out-of-time interactions, time structure of detector sensitivity and read-out, and bunch train structure. According to the detector elements used for measuring pileup:
 * Tracker: only sensitive to in-time pileup
 * Calorimeters: sensitive to out-of-time pileup
 * Muon chambers: sensitive to out-of-time pileup

<img src="fig/episode2/pileup_bx.png" alt="" style="width:50%">

## Pileup mitigation algorithms

<img src="fig/episode2/pileup_eta.png" alt="" style="width:50%">

Many clever ways have been devised to remove the effects of pileup from physics analyses and
objects. Pileup affects all objects (MET, muons, etc.). We are focusing on jets today.

### $\rho$ pileup correction

Imagine making a grid out of your detector, then $\rho$ is the median patch value (pT/area). Therefore, the corrected jet momentum is:
$$p_T^{corr} = p_T^{raw} - (\rho \times area)$$

This works because pileup is expected to be isotropic. This is a simplistic version of what the L1 JECs do to remove pileup. More about JECs later.

<img src="fig/episode2/rho.png" alt="" style="width:50%">

### Exercise 4.1

Before we get into mitigating pileup effects, let's first examine measures of pileup in more detail. We will discuss event-by-event variables that can be used to characterize the pileup and this will give us some hints into thinking about how to deal with it. We can define:

 * NPU: the number of pileup interactions that have been added to the event in the current bunch crossing
 * mu: the true mean number of the poisson distribution for this event from which the number of interactions each bunch crossing has been sampled
 * $\rho$: rho from all PF Candidates, used e.g. for JECs
 * NPV: total number of reconstructed primary vertices

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For the first part, open the notebook called `Pileup.ipynb` and run **Exercise 4.1: Pileup event variables**.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

## Question 4.1
Why are there a different amount of pileup interactions than primary vertices?

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::: solution

## Solution 4.1
There is a vertex finding efficiency, which in Run I was about 72%. This means that $N_{PV}\simeq0.72{\cdot}N_{PU}$

::::::::::::::::::::::::

<!-- THIS I DIDN"T KNOW HOW TO DO WITH NANO
<font color='red'>Question 2: How many pileup interactions are simulated before and after the in-time bunch crossing?</font><details>
<summary><font color='blue'>Hint</font></summary>
Try running the command `t.Scan("bxns:tnpu:npu")`
</details><details>
<summary><font color='blue'>Show answer...</font></summary>
There are 12 interactions before and 3 after.
</details>
-->

:::::::::::::::::::::::::::::::::::::: challenge

## Question 4.2
Rho is the measure of the density of the pileup in the event. It's measured in terms of GeV per unit area. Can you think of ways we can use this information the correct for the effects of pileup?

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::: solution

## Solution 4.2 
From the jet $p_{T}$ simply subtract off the average amount of pileup expected in a jet of that size. Thus $p_{T}^{corr}{\simeq}p_{T}^{reco}-\rho{\cdot}area$

::::::::::::::::::::::::


:::::::::::::::::::::::: solution

## Solution 4.3
A majority of the constituents in a jet come from pions. Pions come in neutral ($\pi^{0}$) and charged ($\pi^{\pm}$) varieties. Naively you would expect the composition to be two thirds charged hadrons and one third neutral hadrons. However, we know that $\pi^{0}$ decays to two photons, which leads to a large photon fraction.
<img src="fig/episode2/efracs_particles_8TeV.png" alt="Jet Composition MC" width="380px" />

::::::::::::::::::::::::

### Charged Hadron Subtraction (CHS)

Tracking is a major tool in CMS. We can identify most charged particles from non-leading primary vertices, CHS removes these particles. 


### PileUp Per Particle Identification (PUPPI)

Unfortunately, pileup is not really isotropic, it is uneven:

<img src="fig/episode2/puppi_rho.svg" alt="">

PUPPI is trying to have an inherently local correction based on the following information: A particle from the hard scatter process is likely near (geometrically) other particles from the same interaction and have a generally higher pT. We expect particles from pileup to have no shower structure, have generally lower pT, and be uncorrelated with particles from the leading vertex.

<img src="fig/episode2/puppi.svg" alt="">


### Exercise 4.2

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part open the notebook called `Pileup.ipynb` and run **Exercise 4.2: Run 3 PUPPI Jets & Tight Jet ID**.

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: discussion

## Discussion 4.1
In Run 3 NanoAODv15, `events.Jet` is already **PUPPI**. How does applying Tight Jet ID change the $p_{\mathrm{T}}$ and $\eta$ distributions?

::::::::::::::::::::::::::::::::::::::

## Pileup reweighting

Start with chosen input distribution – the instantaneous luminosity for a given event is sampled from this distribution to obtain the mean number of interactions in each beam crossing. The number of interactions for each beam crossing that will be part of the event (in- and out-of-time) is taken from a poisson distribution with the predetermined mean. The input distribution is thus smeared by convolving with a poisson distribution in each bin. This is what the observed distribution should look like after the poisson fluctuations of each interaction

<img src="fig/episode2/pu_reweight.svg" alt="" style="width:50%">

The __Goal__ of the pileup reweighting procedure is to match the generated pileup distribution to the one found in data:
 * Step 1: Create the weights
 * Step 2: Apply the event-by-event weights

<img src="fig/episode2/pu_reweight_procedure.svg" alt="">


### Exercise 4.3

Here we are going to produce a file containing the weights used for pileup reweighting using
`json-pog` and `correctionlib`. 

:::::::::::::::::::::::::::::::::::::: checklist

## Open a notebook

For this part open the notebook called `Pileup.ipynb` and run the Exercise 4.3

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

## Question 4.4
Ask yourself what pileup reweighting is doing. How large do you expect the pileup weights to be?

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

## Question 4.5
In what unit will the x-axis be plotted? Another way of asking this is what pileup variable can be measured in both data and MC and is fairly robust?

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::: solution

## Solution 4.5
The x-axis is plotted as a function of $\mu$ as this is a true measurement of pileup (additional interactions) and not just some variable which is correlated with pileup. Other options might have been $N_{PV}$, which has an efficiency which is less than 100%, and $\rho$, which assumes that the pileup energy density is uniform. We also get different values of $\rho$ if we measure it for different regions in $\eta$ (i.e. $|\eta|<3$ or $|\eta|<5$).

<img src="fig/episode2/Zmumu_npv.png" alt="Zmumu_npv" width="400px" />
<img src="fig/episode2/Zmumu_rho.png" alt="Zmumu_rho" width="400px" />
<img src="fig/episode2/Zmumu_npv_nputruth.png" alt="Zmumu_npv_nputruth" width="400px" />
<img src="fig/episode2/Zmumu_rho_nputruth.png" alt="Zmumu_rho_nputruth" width="400px" />

::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: challenge

## Question 4.6
Why do the green and red histograms end arount $\mu\approx38$?

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: callout

## More information
For more details on luminosity and pileup recommendations in Run 3, see the [CMS LUM POG documentation](https://cms-luminosity.web.cern.ch/).

::::::::::::::::::::::::::::::::::::::

:::::::::::::::::::::::::::::::::::::: keypoints

- We call pileup the additional $pp$ interactions occurring in the same or neighboring bunch crossings as the hard scatter.
- Many event variables (`nPU`, $\mu = \texttt{nTrueInt}$, $\rho$, $N_{\mathrm{PV}}$) characterize pileup; **pileup reweighting** calibrates the simulated $\mu$ profile to match collision data.
- For mandatory Run 3 **Jet ID** (`jetid.json.gz`), see **Episode 1**.

::::::::::::::::::::::::::::::::::::::::::::::::


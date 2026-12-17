---
title: 'First-Year CMS Graduate Student'
---

## Background

This exercise is designed for a first-year graduate student in experimental particle physics starting their first Run 3 CMS data analysis at FNAL LPC. Participants are expected to know basic Python and `numpy`/`matplotlib`, and have seen introductory collider physics, without prior experience in NanoAOD, `coffea`/`awkward`, or official CMS calibrations (`correctionlib`).

## Goals for This Exercise

- Understand what `events.Jet`, `events.FatJet`, and `events.GenJet` represent in Run 3 NanoAODv15.
- Apply mandatory Run 3 jet cleaning (Jet ID, Jet Veto Maps, and lepton overlap removal) before using jets in an analysis.
- Apply JECs, uncertainties, and JER smearing correctly to Data vs. MC without double-correcting `rawFactor`.
- Understand how modern boosted ML taggers (`GloParT`) compare to classical substructure ($\tau_{21}$) and why mass decorrelation matters.

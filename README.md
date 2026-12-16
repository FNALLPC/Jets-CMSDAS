# CMSDAS Jan 2027 (LPC) — Jet Analysis Short Exercise

This repository contains the **CMS Data Analysis School (CMSDAS) January 2027** Jet Analysis Short Exercise at **FNAL LPC**, including both the Carpentries Workbench lesson website and the Jupyter notebooks.

## For Students

- **Lesson Website**: [https://fnallpc.github.io/Jets-CMSDAS](https://fnallpc.github.io/Jets-CMSDAS)
- **Computing Facility**: [FNAL Elastic Analysis Facility (EAF)](https://analytics.fnal.gov)

Clone the repository inside your EAF JupyterLab terminal:

```bash
git clone https://github.com/FNALLPC/Jets-CMSDAS.git
cd Jets-CMSDAS/notebooks
```

### Notebooks
1. `notebooks/Jets_101.ipynb` — Jet reconstruction, anti-$k_T$, PF candidates, AK4 vs AK8 jets in Run 3 NanoAOD
2. `notebooks/Jet_Energy_Corrections.ipynb` — JEC, uncertainties, and JER smearing with `correctionlib`
3. `notebooks/Jet_Substructure.ipynb` — SoftDrop mass, $N$-subjettiness, ECFs, and boosted object tagging
4. `notebooks/Pileup.ipynb` (Extra) — Pileup effects, PUPPI, Jet ID (`correctionlib`), and pileup reweighting

## For Instructors & Contributors

- **Website**: Built with [The Carpentries Workbench](https://carpentries.github.io/sandpaper-docs/) (`episodes/`, `learners/`, `instructors/`, `config.yaml`) and automatically deployed to GitHub Pages via `.github/workflows/`.
- **Data & Setup**: See [instructors/instructor-notes.md](instructors/instructor-notes.md) for FNAL EOS storage paths, `scripts/copy_datasets_cern_to_fnal.sh`, `notebooks/dataset_config.py`, and `cmslpc` container testing instructions.

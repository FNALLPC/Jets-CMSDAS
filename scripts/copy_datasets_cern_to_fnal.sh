#!/usr/bin/env bash
# Copy CMSDAS Jet Short Exercise RunIII2024Summer24NanoAODv15 datasets
# from CERN EOS to FNAL EOS (/store/user/cmsdas/2027/short-ex-jet/).
# Run this on cmslpc or FNAL EAF with a valid CMS VOMS proxy (voms-proxy-init -voms cms -rfc).

set -euo pipefail

SRC_BASE="root://eosuser.cern.ch//eos/user/c/cmsdas/2026/short-ex-jet/RunIII2024Summer24NanoAODv15"
DST_BASE="root://cmseos.fnal.gov//store/user/cmsdas/2027/short_exercises/jets/RunIII2024Summer24NanoAODv15"

FILES=(
  "QCD-4Jets_Bin-HT-400to600_TuneCP5_13p6TeV_madgraphMLM-pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/2810000/44bfce70-3035-4adc-8ce8-c8006e36d5ac.root"
  "TTtoLNu2Q_TuneCP5_13p6TeV_powheg-pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/2540000/3eefd0bd-f08d-4c54-bb0b-7cccd19b4576.root"
  "TTto4Q_TuneCP5_13p6TeV_powheg-pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/120000/4b74f791-673b-4b21-be3e-c9287790bc40.root"
  "RSGravTo2Glu_Par-kMpl01-M-100_TuneCP5_13p6TeV_pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/2820000/020ef918-15c2-41c7-801d-5de8b473e49c.root"
  "Zto2Q-4Jets_Bin-HT-400to800_TuneCP5_13p6TeV_madgraphMLM-pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/2520000/000916f8-f457-4d29-a64a-378ba6aa7ff1.root"
  "GluGluH-Hto2B_Bin-PT-200_Par-M-125_TuneCP5_13p6TeV_powhegMINLO-pythia8/NANOAODSIM/150X_mcRun3_2024_realistic_v2-v2/120000/38914465-c1cd-4933-b3d6-af00a2e54db1.root"
)

for f in "${FILES[@]}"; do
  echo "Copying ${f}..."
  xrdcp -f -p "${SRC_BASE}/${f}" "${DST_BASE}/${f}"
done

echo "Copying regJet_jerc.json.gz..."
xrdcp -f -p \
  "root://eoscms.cern.ch//eos/cms/store/group/phys_jetmet/ExpJEC/json_files_Reg/Run3Summer24Prompt24/latest/regJet_jerc.json.gz" \
  "root://cmseos.fnal.gov//store/user/cmsdas/2027/short_exercises/jets/json/regJet_jerc.json.gz"

echo "Done! All files copied to /store/user/cmsdas/2027/short_exercises/jets/"

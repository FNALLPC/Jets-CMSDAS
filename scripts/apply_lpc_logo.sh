#!/usr/bin/env bash
# Replace the Software Carpentry header logo with the FNAL LPC logo in site/docs/
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
DOCS_DIR="${ROOT_DIR}/site/docs"
LOGO_SRC="${ROOT_DIR}/episodes/fig/lpc_logo.jpg"

if [[ ! -d "${DOCS_DIR}/assets/images" ]]; then
  echo "Error: ${DOCS_DIR}/assets/images not found. Build the site first." >&2
  exit 1
fi

cp "${LOGO_SRC}" "${DOCS_DIR}/assets/images/lpc_logo.jpg"

python3 - "${DOCS_DIR}" << 'EOF'
import glob, os, sys

docs_dir = sys.argv[1]
for path in glob.glob(os.path.join(docs_dir, "**", "*.html"), recursive=True):
    rel = os.path.relpath(os.path.join(docs_dir, "assets/images/lpc_logo.jpg"), os.path.dirname(path))
    with open(path) as f:
        html = f.read()
    new_html = (
        html.replace('src="assets/images/software-logo.svg"', f'src="{rel}" style="max-height:52px;width:auto;"')
            .replace('src="../assets/images/software-logo.svg"', f'src="{rel}" style="max-height:52px;width:auto;"')
            .replace('src="assets/images/software-logo-sm.svg"', f'src="{rel}" style="max-height:36px;width:auto;"')
            .replace('src="../assets/images/software-logo-sm.svg"', f'src="{rel}" style="max-height:36px;width:auto;"')
            .replace('alt="Software Carpentry"', 'alt="FNAL LPC"')
    )
    if new_html != html:
        with open(path, "w") as f:
            f.write(new_html)
print("Applied LPC logo to site/docs/*.html")
EOF

#!/bin/bash
# create-archive GIT-DIR VERSION
DIR="${1?no directory given}"
VER="${2?no version given}"

chdir "${DIR}"
git checkout "v${VER}"
python3 resources/scripts/ossify.py crates
git add .
git commit -m "Remove non oss code"
git archive --format=tar "--prefix=stalwart-v${VER}/" HEAD | zstd > "stalwart-v${VER}.tar.zst"

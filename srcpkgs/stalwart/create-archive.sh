#!/bin/bash
# create-archive GIT-DIR VERSION
DIR="${1?no directory given}"
VER="${2?no version given}"

chdir "${1}"
git checkout "v${2}"
python3 resources/scripts/ossify.py crates
git add .
git commit -m "Remove non oss code"
git archive --format=tar "--prefix=stalwart-v${version}/" HEAD | zstd > "stalwart-v${version}.tar.zst"

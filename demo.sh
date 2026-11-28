#!/bin/bash
# Terminal demo for jupyterlab/jupyterlab#20560.
# "main" runs the d9b9ce5 checkout, "this PR" runs 56ad80d; both share the same
# Python environment and use a fresh JUPYTERLAB_DIR each.
D=/private/tmp/claude-501/-Users-johnny-oss-contrib/95c52fd1-8362-4252-a81f-1dc0318b045e/scratchpad/jl-demo
VENV=/Users/johnny/oss-contrib/repos/jupyterlab__jupyterlab/.venv-oss/bin

type_cmd() {
  printf '\033[1;32m$\033[0m '
  local s=$1
  for ((i = 0; i < ${#s}; i++)); do printf '%s' "${s:i:1}"; sleep 0.03; done
  printf '\n'
  sleep 0.5
}

note() { printf '\033[1;36m# %s\033[0m\n' "$1"; sleep 1; }

cd "$D/work" || exit 1

note "A project folder that happens to be named like the npm package"
type_cmd "ls -F"
ls -F
sleep 1

note "main (d9b9ce5): the folder is mistaken for a local extension"
type_cmd "jupyter labextension install ipywebcam --no-build"
JUPYTERLAB_DIR=$D/rec-before PATH=$D/bin-before:$VENV:$PATH jupyter labextension install ipywebcam --no-build
echo "(exit code $?)"
sleep 2

note "this PR (56ad80d): ipywebcam is fetched from the npm registry"
type_cmd "jupyter labextension install ipywebcam --no-build"
JUPYTERLAB_DIR=$D/rec-after PATH=$D/bin-after:$VENV:$PATH jupyter labextension install ipywebcam --no-build
echo "(exit code $?)"
sleep 1
type_cmd "jupyter labextension list 2>&1 | grep ipywebcam"
JUPYTERLAB_DIR=$D/rec-after PATH=$D/bin-after:$VENV:$PATH jupyter labextension list 2>&1 | grep ipywebcam
sleep 3

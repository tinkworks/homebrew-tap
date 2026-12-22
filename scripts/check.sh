#!/usr/bin/env bash
# Checks every formula in this checkout with the Homebrew on the PATH. For CI: it installs the tools.
#   scripts/check.sh link      makes this checkout Homebrew's tap tinkworks/tap; never replaces one
#   scripts/check.sh lint      style, audit and every platform's checksum
#   scripts/check.sh install   installs each formula and runs its test
# `brew style` checks this file too, with Homebrew's own layout for shell.
set -euo pipefail

die()
{
  echo "check.sh: $*" >&2
  exit 1
}

tap=tinkworks/tap
root=$(cd "$(dirname "$0")/.." && pwd -P)
dir="$(brew --repository)/Library/Taps/tinkworks/homebrew-tap"

formulas=()
for file in "${root}"/Formula/*.rb
do
  [[ -e "${file}" ]] || die "no formula in ${root}/Formula"
  formulas+=("${tap}/$(basename "${file}" .rb)")
done

if [[ "${1:-}" == lint || "${1:-}" == install ]]
then
  [[ "${dir}" -ef "${root}" ]] || die "${dir} is not this checkout: run scripts/check.sh link first"
fi

case "${1:-}" in
  link)
    [[ ! -e "${dir}" && ! -L "${dir}" ]] || die "${dir} exists already"
    mkdir -p "$(dirname "${dir}")"
    ln -s "${root}" "${dir}"
    brew trust "${tap}"
    ;;
  lint)
    # Every system and CPU, not only this machine's: a formula can load on one and not on another.
    brew audit --strict --os=all --arch=all --tap "${tap}"
    brew style "${tap}"
    # One download at a time: one formula's archives, fetched together, race for the same link in the cache.
    HOMEBREW_DOWNLOAD_CONCURRENCY=1 brew fetch --formula --all-platforms "${formulas[@]}"
    ;;
  install)
    failed=()
    for formula in "${formulas[@]}"
    do
      if ! brew install --formula "${formula}" || ! brew test "${formula}"
      then
        failed+=("${formula}")
      fi
    done
    [[ "${#failed[@]}" -eq 0 ]] || die "failed: ${failed[*]}"
    echo "installed and tested: ${#formulas[@]} formulas"
    ;;
  *)
    echo "usage: scripts/check.sh link|lint|install" >&2
    exit 2
    ;;
esac

#!/usr/bin/env bash
# Checks the formulas in this checkout. All but `names` use the Homebrew on the PATH, for CI: they change it.
#   scripts/check.sh names           each formula's class, description and URLs fit its name and the README
#   scripts/check.sh tap             copies this checkout to Homebrew as the tap tinkworks/tap; never replaces one
#   scripts/check.sh lint            style and audit
#   scripts/check.sh fetch [REV]     downloads every system's archive and checks its checksum
#   scripts/check.sh install [REV]   installs each formula and runs its test
# With REV, `fetch` and `install` take the formulas that changed since REV, or all of them when a file changed
# that is neither a formula nor text.
set -euo pipefail

die()
{
  echo "check.sh: $*" >&2
  exit 1
}

tap=tinkworks/tap
root=$(cd "$(dirname "$0")/.." && pwd -P)

# Homebrew loads formulas from subfolders of Formula too. Only Formula/<name>.rb is allowed, so none goes unchecked.
names=()
while IFS= read -r file
do
  name=${file#"${root}/Formula/"}
  name=${name%.rb}
  [[ -f "${file}" && ! -L "${file}" && "${file}" == *.rb && "${name}" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] ||
    die "${file}: only plain files named Formula/<name>.rb, in lower case with hyphens, belong here"
  names+=("${name}")
done < <(find "${root}/Formula" -mindepth 1 | LC_ALL=C sort)
[[ "${#names[@]}" -gt 0 ]] || die "no formula in ${root}/Formula"

# ci-setup is class CiSetup.
class_of()
{
  awk -F- '{ for (i = 1; i <= NF; i++) printf "%s%s", toupper(substr($i, 1, 1)), substr($i, 2) }' <<<"$1"
}

# The value of the one line in file $1 that starts with $2; empty when there is none, or more than one.
only()
{
  awk -v start="$2" 'index($0, start) == 1 { n++; line = substr($0, length(start) + 1) }
    END { if (n == 1) print line }' "$1"
}

problems=0
problem()
{
  echo "check.sh: $*" >&2
  problems=$((problems + 1))
}

check_names()
{
  local name file want desc repo row listed
  for name in "${names[@]}"
  do
    file="${root}/Formula/${name}.rb"
    repo="https://github.com/tinkworks/${name}"
    want=$(class_of "${name}")
    [[ "$(only "${file}" "class ")" == "${want} < Formula" ]] ||
      problem "${name}.rb: its one class must be: class ${want} < Formula"
    [[ "$(only "${file}" "  homepage ")" == "\"${repo}\"" ]] || problem "${name}.rb: its homepage must be ${repo}"
    # What a description says can't be checked, but a changed one has to be changed in the README too.
    desc=$(only "${file}" "  desc ")
    desc=${desc#\"}
    desc=${desc%\"}
    row="| [\`${name}\`](${repo}) | ${desc} |"
    [[ -n "${desc}" ]] || problem "${name}.rb: it needs one desc"
    grep -qF -- "${row}" "${root}/README.md" ||
      problem "${name}.rb: README.md has no row that starts with: ${row}"
    awk -v start="url \"${repo}/releases/download/v" '
      /^ *url "/ { n++; sub(/^ */, ""); if (index($0, start) != 1) bad = 1 }
      END { exit !(n && !bad) }' "${file}" ||
      problem "${name}.rb: every url must be a release of ${repo}"
    grep -qF "shell_output(\"#{bin}/${name} --version\")" "${file}" ||
      problem "${name}.rb: its test must run ${name} --version"
  done
  # shellcheck disable=SC2016 # the backquotes are the README's
  while IFS= read -r listed
  do
    [[ -f "${root}/Formula/${listed}.rb" ]] || problem "README.md lists ${listed}, which has no formula"
  done < <(sed -n 's/^| \[`\([^`]*\)`\].*/\1/p' "${root}/README.md")
  [[ "${problems}" -eq 0 ]] || die "${problems} problems"
  echo "names fit: ${#names[@]} formulas"
}

tap_dir()
{
  echo "$(brew --repository)/Library/Taps/tinkworks/homebrew-tap"
}

need_tap()
{
  local dir
  dir=$(tap_dir)
  diff -r "${root}/Formula" "${dir}/Formula" ||
    die "${dir} doesn't have this checkout's formulas: run scripts/check.sh tap first"
}

# Sets `formulas` to those to check: all of them, or what changed since revision $1. Exits when that is none.
select_formulas()
{
  local changed file name all=
  formulas=()
  if [[ -z "${1:-}" ]]
  then
    all=1
  else
    changed=$(git -C "${root}" diff --name-only --no-renames "$1" HEAD) || die "can't tell what changed since $1"
    while IFS= read -r file
    do
      case "${file}" in
        Formula/*.rb)
          # A formula that was removed has nothing to install.
          [[ ! -e "${root}/${file}" ]] || formulas+=("${tap}/$(basename "${file}" .rb)")
          ;;
        "" | *.md | LICENSE) ;;
        *)
          echo "${file} changed: taking every formula"
          all=1
          ;;
      esac
    done <<<"${changed}"
  fi
  if [[ -n "${all}" ]]
  then
    formulas=("${names[@]/#/${tap}/}")
  elif [[ "${#formulas[@]}" -eq 0 ]]
  then
    echo "no formula changed since $1"
    exit 0
  fi
}

case "${1:-}" in
  names)
    check_names
    ;;
  tap)
    dir=$(tap_dir)
    [[ ! -e "${dir}" && ! -L "${dir}" ]] || die "${dir} exists already"
    mkdir -p "$(dirname "${dir}")"
    # A copy, not a link: the sandbox Homebrew installs and tests in may not read the checkout's folder.
    cp -R "${root}" "${dir}"
    brew trust --tap "${tap}"
    ;;
  lint)
    need_tap
    # Every system and CPU, not only this machine's: a formula can load on one and not on another.
    brew audit --strict --os=all --arch=all --tap "${tap}"
    brew style --formula "${names[@]/#/${tap}/}"
    ;;
  fetch)
    need_tap
    select_formulas "${2:-}"
    # One download at a time: one formula's archives, fetched together, race for the same link in the cache.
    HOMEBREW_DOWNLOAD_CONCURRENCY=1 brew fetch --formula --all-platforms "${formulas[@]}"
    ;;
  install)
    need_tap
    select_formulas "${2:-}"
    failed=()
    for formula in "${formulas[@]}"
    do
      if ! brew install --formula "${formula}" || ! brew test "${formula}"
      then
        failed+=("${formula}")
      fi
    done
    [[ "${#failed[@]}" -eq 0 ]] || die "failed: ${failed[*]}"
    echo "installed and tested: ${formulas[*]}"
    ;;
  *)
    echo "usage: scripts/check.sh names|tap|lint|fetch [REV]|install [REV]" >&2
    exit 2
    ;;
esac

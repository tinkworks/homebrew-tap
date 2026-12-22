#!/usr/bin/env bash
# Breaks a copy of the tap in one way at a time: `check.sh names` must refuse each, by the message given here.
# Also tries which formulas `install` takes for a change, with a fake brew. Needs no Homebrew and installs nothing.
set -euo pipefail

root=$(cd "$(dirname "$0")/.." && pwd -P)
work=$(mktemp -d)
trap 'rm -rf "${work}"' EXIT
failed=0

fail()
{
  echo "FAIL: $*" >&2
  failed=1
}

fresh()
{
  rm -rf "${work}/tap"
  mkdir "${work}/tap"
  cp -R "${root}/Formula" "${root}/README.md" "${root}/scripts" "${work}/tap/"
}

# refuses WHAT MESSAGE: the copy as it is now is refused with MESSAGE.
refuses()
{
  local out
  if out=$(bash "${work}/tap/scripts/check.sh" names 2>&1)
  then
    fail "$1: accepted"
  elif [[ "${out}" != *"$2"* ]]
  then
    fail "$1: refused, but not with '$2': ${out}"
  fi
}

# edit FILE SED: changes a file of a fresh copy, and fails when that changes nothing.
edit()
{
  fresh
  sed "$2" "${root}/$1" >"${work}/tap/$1"
  ! cmp -s "${root}/$1" "${work}/tap/$1" || fail "the edit '$2' changes nothing in $1"
}

fresh
bash "${work}/tap/scripts/check.sh" names || fail "the tap as it is: refused"

edit Formula/reseetz.rb 's/^class Reseetz /class RustBuild /'
refuses "another tool's class" "reseetz.rb: its one class must be: class Reseetz < Formula"
edit Formula/ci-setup.rb 's/^class CiSetup /class Cisetup /'
refuses "a class without its capital" "ci-setup.rb: its one class must be: class CiSetup < Formula"
edit Formula/reseetz.rb 's|^  desc ".*"|  desc "HTTP/1.1+2 server, client, and load generator (reseetz)"|'
refuses "another tool's description" "reseetz.rb: README.md has no row"
edit Formula/erk.rb '/^  desc /d'
refuses "no description" "erk.rb: it needs one desc"
edit Formula/erk.rb 's|^  desc .*|  desc "Something else"@&|'
tr '@' '\n' <"${work}/tap/Formula/erk.rb" >"${work}/erk.rb"
cp "${work}/erk.rb" "${work}/tap/Formula/erk.rb"
refuses "two descriptions" "erk.rb: it needs one desc"
edit Formula/erk.rb 's|^  homepage ".*"|  homepage "https://github.com/tinkworks/tot"|'
refuses "another tool's homepage" "erk.rb: its homepage must be"
edit Formula/one-unit.rb '/musl/s|tinkworks/one-unit/|tinkworks/erk/|'
refuses "another tool's archive" "one-unit.rb: every url must be a release of"
edit Formula/tot.rb 's/ --version/ --help/'
refuses "a test of something else" "tot.rb: its test must run tot --version"
fresh
cp "${root}/Formula/erk.rb" "${work}/tap/Formula/new.rb"
refuses "a new formula with another's content" "new.rb: its one class must be: class New < Formula"
fresh
rm "${work}/tap/Formula/tot.rb"
refuses "a README row without a formula" "README.md lists tot, which has no formula"
fresh
mkdir "${work}/tap/Formula/more"
cp "${root}/Formula/erk.rb" "${work}/tap/Formula/more/"
refuses "a formula in a subfolder" "only plain files named Formula/<name>.rb"
fresh
rm "${work}/tap/Formula/"*
refuses "no formula at all" "no formula in"

# Which formulas `install` takes. The fake brew has the tap already and only says what it was asked.
fresh
tap="${work}/tap"
mkdir -p "${work}/bin" "${work}/brew/Library/Taps/tinkworks"
ln -s "${tap}" "${work}/brew/Library/Taps/tinkworks/homebrew-tap"
cat >"${work}/bin/brew" <<BREW
#!/bin/sh
[ "\$1" = --repository ] && { echo "${work}/brew"; exit; }
echo "brew \$*"
[ "\$*" != "\${FAKE_BREW_FAILS:-}" ]
BREW
chmod +x "${work}/bin/brew"

commit()
{
  git -C "${tap}" add -A
  git -C "${tap}" -c user.name=test -c user.email=test@example.com -c commit.gpgsign=false commit -q -m test
}

# installs WHAT WANT [REV]: `install` tests exactly the formulas in WANT, separated by spaces.
installs()
{
  local out
  out=$(PATH="${work}/bin:${PATH}" bash "${tap}/scripts/check.sh" install "${3:-}" 2>&1) || fail "$1: ${out}"
  out=$(sed -n 's|^brew test tinkworks/tap/||p' <<<"${out}" | xargs)
  [[ "${out}" == "$2" ]] || fail "$1: tested '${out}', not '$2'"
}

git -C "${tap}" init -q
commit
every=$(cd "${root}/Formula" && printf '%s\n' *.rb | sed 's/\.rb$//' | LC_ALL=C sort | xargs)
installs "without a revision" "${every}"
echo "# changed" >>"${tap}/Formula/erk.rb"
echo "changed" >>"${tap}/README.md"
commit
installs "one formula changed" "erk" "HEAD^1"
if PATH="${work}/bin:${PATH}" FAKE_BREW_FAILS="test tinkworks/tap/erk" \
  bash "${tap}/scripts/check.sh" install "HEAD^1" >/dev/null 2>&1
then
  fail "a formula whose test fails: accepted"
fi
echo "changed" >>"${tap}/README.md"
commit
installs "only text changed" "" "HEAD^1"
rm "${tap}/Formula/tot.rb"
commit
installs "a formula removed" "" "HEAD^1"
echo "# changed" >>"${tap}/scripts/check.sh"
echo "# changed" >>"${tap}/Formula/erk.rb"
commit
installs "the checks changed" "${every/ tot/}" "HEAD^1"
if PATH="${work}/bin:${PATH}" bash "${tap}/scripts/check.sh" install no-such-revision >/dev/null 2>&1
then
  fail "a revision that isn't there: accepted"
fi

[[ "${failed}" -eq 0 ]] || exit 1
echo "check-test.sh: all as expected"

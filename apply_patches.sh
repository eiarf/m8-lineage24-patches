#!/bin/bash
# apply_patches.sh — idempotent patch applier for the M8 LineageOS 24 tree ([R14]).
# usage: apply_patches.sh <tree top> [patches dir]
# For each project listed in PROJECTS.txt: verify base commit, then `git am`; if a patch is
# already applied (same git patch-id in m8-base..HEAD) it is skipped; if `git am` fails, fall back to raw `git apply` (3-way off).
set -uo pipefail
TOP="${1:?tree top}"; PD="${2:-$(cd "$(dirname "$0")" && pwd)/patches}"
fail=0
while read -r proj base n; do
  [ -n "$proj" ] || continue
  d="$PD/${proj//\//__}"; g="git -C $TOP/$proj"
  if ! $g rev-parse -q --verify HEAD >/dev/null 2>&1; then echo "MISSING  $proj"; fail=1; continue; fi
  $g config user.name >/dev/null 2>&1 || { $g config user.name "m8 builder"; $g config user.email "m8@localhost"; }
  $g rev-parse -q --verify m8-base >/dev/null 2>&1 || $g tag m8-base "$base" 2>/dev/null || $g tag m8-base HEAD
  [ "$($g rev-parse m8-base)" = "$base" ] || echo "WARN     $proj base is $($g rev-parse --short m8-base), patches were made on ${base:0:8}"
  for p in "$d"/*.patch; do
    subj=$(sed -n 's/^Subject: \(\[PATCH[^]]*\] \)\?//p' "$p" | head -1)
    pid=$(git patch-id --stable < "$p" | cut -d' ' -f1)
    if $g log -p --format='commit %H' m8-base..HEAD 2>/dev/null | git patch-id --stable | cut -d' ' -f1 | grep -qxF -- "$pid"; then echo "SKIP     $proj $(basename "$p")"; continue; fi
    if $g am -q --keep-cr "$p" >/dev/null 2>&1; then echo "APPLIED  $proj $(basename "$p")"; continue; fi
    $g am --abort >/dev/null 2>&1
    if $g apply --check "$p" 2>/dev/null && $g apply "$p" && $g add -A && $g commit -q -m "$subj"; then
      echo "APPLIED* $proj $(basename "$p") (raw diff fallback)"
    else echo "FAILED   $proj $(basename "$p")"; fail=1; fi
  done
done < "$PD/PROJECTS.txt"
while read -r kind path target; do
  [ "$kind" = symlink ] || continue
  if [ "$(readlink "$TOP/$path" 2>/dev/null)" = "$target" ]; then echo "SKIP     fixture $path"
  else ln -sfn "$target" "$TOP/$path" && echo "APPLIED  fixture $path -> $target"; fi
done < "$PD/FIXTURES.txt"
[ $fail -eq 0 ] && echo "ALL PATCHES OK" || { echo "SOME PATCHES FAILED"; exit 1; }

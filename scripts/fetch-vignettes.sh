#!/usr/bin/env bash
# Haalt de vignettes uit de restriktor-pakketrepo op, zodat de GORIC(A)-
# tutorials op de website altijd gelijk lopen met het pakket.
# Quarto draait dit script automatisch vóór elke render (pre-render).
#
#   RESTRIKTOR_REPO  (standaard: https://github.com/LeonardV/restriktor)
#   RESTRIKTOR_REF   branch of tag (standaard: de standaardbranch van de repo)
#   SKIP_VIGNETTE_FETCH=1  gebruik de bestaande map vignettes/ (offline werken)
set -euo pipefail

# Bij 'quarto preview' en het renderen van losse bestanden niet opnieuw ophalen.
if [[ "${QUARTO_PROJECT_RENDER_ALL:-1}" != "1" || "${SKIP_VIGNETTE_FETCH:-0}" == "1" ]]; then
  exit 0
fi

REPO="${RESTRIKTOR_REPO:-https://github.com/LeonardV/restriktor}"
REF="${RESTRIKTOR_REF:-}"
BRANCH_ARGS=()
[[ -n "$REF" ]] && BRANCH_ARGS=(--branch "$REF")
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

if ! git clone --quiet --depth 1 "${BRANCH_ARGS[@]}" --filter=blob:none --sparse "$REPO" "$TMP/pkg" 2>/dev/null; then
  if [[ -d vignettes ]]; then
    echo "fetch-vignettes: ophalen mislukt, bestaande vignettes/ worden gebruikt." >&2
    exit 0
  fi
  echo "fetch-vignettes: kon $REPO (${REF:-standaardbranch}) niet ophalen." >&2
  exit 1
fi
git -C "$TMP/pkg" sparse-checkout set vignettes >/dev/null

rm -rf vignettes
cp -r "$TMP/pkg/vignettes" vignettes
echo "fetch-vignettes: $(ls vignettes/*.Rmd | wc -l) vignettes opgehaald uit $REPO${REF:+@$REF}"

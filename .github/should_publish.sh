#!/usr/bin/env bash
# Affiche « true » si la base est à publier : prix Cardmarket plus récents que
# la dernière publication, ou dernière publication de plus de 30 heures
# (Cardmarket en panne : les cartes et les prix Scryfall suffisent).
#
# Pour les essais : GUIDE_DATE, PUBLISHED_DATE et NOW remplacent les lectures.
set -euo pipefail

guide_url=https://downloads.s3.cardmarket.com/productCatalog/priceGuide/price_guide_1.json

if [ -z "${PUBLISHED_DATE+x}" ]; then
  tag=$(gh release list --limit 50 --json tagName,createdAt \
    --jq '[.[] | select(.tagName | startswith("card-db-v"))] | sort_by(.createdAt) | last.tagName // ""')
  PUBLISHED_DATE=
  if [ -n "$tag" ]; then
    PUBLISHED_DATE=$(gh release download "$tag" --pattern manifest.json --output - \
      | jq -r .generatedAt) || PUBLISHED_DATE=
  fi
fi
if [ -z "${GUIDE_DATE+x}" ]; then
  GUIDE_DATE=$(curl -fsSI --retry 3 -A "MTGCollectionCardDb/1.0" "$guide_url" \
    | tr -d '\r' | sed -n 's/^last-modified: //Ip') || GUIDE_DATE=
fi

if [ -z "$PUBLISHED_DATE" ]; then
  echo true
  exit
fi
published=$(date -u -d "$PUBLISHED_DATE" +%s)
now=$(date -u -d "${NOW:-now}" +%s)
if [ $((now - published)) -gt $((30 * 3600)) ]; then
  echo true
elif [ -z "$GUIDE_DATE" ]; then
  echo false
else
  # 10 minutes de marge : une construction commencée juste avant la sortie du
  # guide a pu lire l'ancien.
  guide=$(date -u -d "$GUIDE_DATE" +%s)
  if [ "$published" -lt $((guide + 600)) ]; then echo true; else echo false; fi
fi

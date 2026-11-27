#!/usr/bin/env bash
# PubMed Scraper - curl examples
# Replace YOUR_TOKEN with an Apify API token (https://console.apify.com/account/integrations).

set -euo pipefail

ACTOR="Turboextract~pubmed-articles"
TOKEN="${APIFY_TOKEN:-YOUR_TOKEN}"

# 1. Free full text papers on large language models (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "large language models"
    ],
    "onlyFreeFullText": true
  }'

# 2. Alzheimer RCTs from the last 90 days (start a run)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/runs?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "alzheimer"
    ],
    "articleType": "rct",
    "publishedWithinDays": 90,
    "maxResults": 200
  }'

# 3. New CRISPR reviews (wait and get the dataset items in one call)
curl -sS -X POST "https://api.apify.com/v2/acts/${ACTOR}/run-sync-get-dataset-items?token=${TOKEN}" \n  -H "Content-Type: application/json" \n  -d '{
    "searchQueries": [
      "crispr"
    ],
    "articleType": "review",
    "publishedWithinDays": 30
  }'

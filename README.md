# PubMed Scraper: Articles, Abstracts, Authors and Affiliations

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/pubmed-articles)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.0005%20per%20article-brightgreen)](#pricing)

**Export PubMed articles by search, with title, abstract, journal, authors, affiliations, publication and PubMed dates, DOI, PMC link, MeSH terms, keywords, publication types and grant agencies.** Filter by reviews, clinical trials or free full text. No API key.

In one test, `crispr` returned 933 articles added to PubMed in the last 30 days, and `glp-1 obesity` with the trial filter found 19 randomized controlled trials in 90 days.

**Try it now →** [apify.com/Turboextract/pubmed-articles](https://apify.com/Turboextract/pubmed-articles)

---

## Why this exists

- The PubMed website exports citations in formats that are hard to analyse.
- Abstracts, affiliations, MeSH terms and DOIs need parsing from XML.
- Monitoring a topic every week means repeating the same search by hand.
- Life science teams need new papers and trials in one sheet.

---

## Who this is for

- **Pharma and biotech teams** monitoring new research in their field
- **Medical affairs and market access** tracking trials and reviews
- **Researchers and students** building literature review datasets
- **Medtech and life science sales** finding active research groups
- **AI and data teams** building biomedical text datasets

---

## What you get

```json
{
  "pmid": "43061281",
  "title": "Modern cell-based assays for biomedical research: from conventional methods to AI-driven high content analysis.",
  "abstract": "In vitro cell-based assays are fundamental tools in biomedical research...",
  "journal": "In vitro models",
  "issn": "2731-3441",
  "publicationDate": "2027-12",
  "electronicDate": "2026-11-18",
  "addedToPubMed": "2026-11-20",
  "authors": ["Chintha Venkataramaiah"],
  "affiliations": ["Department of Psychiatry, Saveetha Institute of Medical and Technical Sciences, Saveetha University, Chennai, India."],
  "publicationTypes": ["Journal Article", "Review"],
  "keywords": ["Organoids", "Organ-on-a-chip", "Single-cell omics"],
  "language": "eng",
  "doi": "10.1007/s44164-026-00162-6",
  "pmcId": "PMC13782293",
  "url": "https://pubmed.ncbi.nlm.nih.gov/43061281/",
  "doiUrl": "https://doi.org/10.1007/s44164-026-00162-6",
  "query": "crispr"
}
```

The sample is shortened. Rows also include volume, issue, pages, first and last author, MeSH terms, grant agencies, journal country and PMC link. Email addresses are removed from affiliations.

---

## How it works

```mermaid
flowchart LR
    A[Searches] --> C[PubMed search]
    B[Days, type, free text] --> C
    C --> D[Article IDs]
    D --> E[Article records in batches of 200]
    E --> F[Article rows]
```

---

## Quick start

1. Click **Try for free**.
2. Add **Searches**, like `crispr` or `semaglutide[ti]`. Full PubMed syntax works.
3. Set **Added within days** (default 30) and an optional **Article type**.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~pubmed-articles/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"searchQueries": ["alzheimer"], "articleType": "rct", "publishedWithinDays": 90, "maxResults": 200}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/pubmed-articles").call(run_input={"searchQueries": ["large language models"], "onlyFreeFullText": True})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["title"], row["journal"], row["doi"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `searchQueries` | – | PubMed searches, full syntax supported |
| `publishedWithinDays` | 30 | Added to PubMed in the last N days, 0 for all |
| `articleType` | any | Reviews, systematic reviews, meta-analyses, trials, RCTs, case reports |
| `onlyFreeFullText` | false | Free full text only |
| `sort` | newest | Newest, best match or journal issue date |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.0005 per article delivered.** 1,000 articles cost $0.50.

| Option | 1,000 articles |
|---|---|
| **PubMed Scraper** | **$0.50** |
| Copying from the PubMed website | hours |
| Literature monitoring services | $200+ a month |

---

## Common use cases

- **Weekly literature alerts**: new papers on your drug, device or disease
- **Clinical trial watch**: new RCTs and phase results
- **Literature reviews**: structured exports with abstracts and DOIs
- **Research group discovery**: authors and institutions active in a topic
- **AI datasets**: abstracts with MeSH labels for training and RAG

---

## Tips for best results

- Use field tags to narrow: `[ti]` title, `[tiab]` title and abstract, `[au]` author, `[mh]` MeSH term.
- Combine with AND, OR and NOT, like `obesity AND (semaglutide OR tirzepatide)`.
- Set **Added within days** to 1 and schedule daily for alerts.
- Each search returns up to 9,999 articles. Split big topics by date or term.

---

## Pairs well with

- [arXiv Papers Scraper](https://apify.com/Turboextract/arxiv-papers): preprints in AI, physics and more
- [Clinical Trial Monitor](https://apify.com/Turboextract/clinical-trial-monitor): trials from ClinicalTrials.gov
- [Research Citation Explorer](https://apify.com/Turboextract/research-citation-explorer): citations from OpenAlex

---

## FAQ

**Do I need a key?** No. The actor uses NCBI's public E-utilities API.

**Does it include full text?** It includes the abstract and links to PMC full text when it is free.

**How far back does it go?** PubMed covers more than 37 million citations back to the 1800s. Set days to 0 for the full archive.

**How fresh is the data?** PubMed adds new citations every day. The actor reads them live.

**Is it legal?** PubMed citation data is public. Abstracts may be copyrighted by their publishers, so check reuse rights for your purpose.

---

## SEO keywords

PubMed scraper, PubMed API export, PubMed abstracts to CSV, medical literature search, clinical trial publications, biomedical research dataset, MeSH terms export, literature review tool

---

## Support

- Actor page: https://apify.com/Turboextract/pubmed-articles
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.

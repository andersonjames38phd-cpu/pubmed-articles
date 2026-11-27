"""PubMed Scraper - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Free full text papers on large language models
run = client.actor("Turboextract/pubmed-articles").call(run_input={
    "searchQueries": [
        "large language models"
    ],
    "onlyFreeFullText": True
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("title"), item.get("journal"), item.get("doi"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")

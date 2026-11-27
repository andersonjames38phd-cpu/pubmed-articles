// PubMed Scraper - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Alzheimer RCTs from the last 90 days
const run = await client.actor('Turboextract/pubmed-articles').call({
    "searchQueries": [
        "alzheimer"
    ],
    "articleType": "rct",
    "publishedWithinDays": 90,
    "maxResults": 200
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.title, item.journal, item.doi);
}

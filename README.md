<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=aljazeera-scraper"><img src="images/banner.png" alt="Al Jazeera Scraper API by Piloterr – scrape Al Jazeera data as JSON" width="100%"></a>
</p>

# Al Jazeera Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=aljazeera-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Al Jazeera Scraper API** lets you extract public data from Al Jazeera as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Al Jazeera Article API** — Read an Al Jazeera article from its URL: headline, summary, authors, publication dates, main image and body paragraphs.
- **Al Jazeera Search API** — List Al Jazeera headlines and links from the front page or a section, or filter the front page headlines by keyword.

Use it for media monitoring, news aggregation, sentiment analysis, market intelligence or grounding LLM answers with fresh articles.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Al Jazeera Article API](#al-jazeera-article-api) | `/v2/aljazeera/article` | 100 | Read an Al Jazeera article from its URL |
| [Al Jazeera Search API](#al-jazeera-search-api) | `/v2/aljazeera/search` | 100 | List Al Jazeera headlines and links from the front page or a section, or filter the front page headlines by keyword. |

## Table of contents

- [How it works](#how-it-works)
- [Al Jazeera Article API](#al-jazeera-article-api)
- [Al Jazeera Search API](#al-jazeera-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=aljazeera-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Al Jazeera Article API

Read an Al Jazeera article from its URL: headline, summary, authors, publication dates, main image and body paragraphs.

`GET | POST https://api.piloterr.com/v2/aljazeera/article` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | URL of an article on aljazeera.com. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/aljazeera/article",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.aljazeera.com/news/2026/12/28/world-reacts-to-us-military-attack-on-cuba",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AlJazeeraArticle = {
  url?: string;
  title?: string;
  authors?: string[];
  image_url?: string;
  paragraphs?: string[];
  updated_at?: string;
  description?: string;
  published_at?: string;
};

const params = new URLSearchParams({
  "query": "https://www.aljazeera.com/news/2026/12/28/world-reacts-to-us-military-attack-on-cuba",
});

const response = await fetch(`https://api.piloterr.com/v2/aljazeera/article?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AlJazeeraArticle;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/aljazeera/article
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.aljazeera.com/news/2026/12/28/world-reacts-to-us-military-attack-on-cuba"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "url": "https://www.aljazeera.com/economy/2026/12/28/chinas-economy-is-entering-2027-burdened-by-consumers-who-wont-spend",
  "title": "China’s economy is entering 2027 burdened by consumers who won’t spend",
  "authors": [
    "example",
    "example"
  ],
  "image_url": "https://www.aljazeera.com/wp-content/uploads/2026/12/AP24199584131644-1797901802.jpg?resize=1920%2C1440",
  "paragraphs": [
    "The world’s second-largest economy is increasingly reliant on exports, leaving it vulnerable to rising protectionism.",
    "Beijing, China – For food kiosk operator Yang, making ends meet seems to get harder every year."
  ],
  "updated_at": "2026-12-28T02:04:35Z",
  "description": "The world’s second-largest economy is increasingly reliant on exports, leaving it vulnerable to rising protectionism.",
  "published_at": "2026-12-28T02:04:35Z"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `url` | string | URL of the article. |
| `title` | string | Headline of the article. |
| `authors` | string[] | Names credited on the article. |
| `image_url` | string | Main image of the article. |
| `paragraphs` | string[] | Body text, one string per paragraph, up to 30. |
| `updated_at` | string | Last update date and time, ISO 8601 in UTC. |
| `description` | string | Summary shown under the headline. |
| `published_at` | string | Publication date and time, ISO 8601 in UTC. |

## Al Jazeera Search API

List Al Jazeera headlines and links from the front page or a section, or filter the front page headlines by keyword.

`GET | POST https://api.piloterr.com/v2/aljazeera/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | — | Empty for the front page, a URL on aljazeera.com, or a keyword that must appear in a front page headline. |
| `page` | number | — | Result page, starting at 1, 20 results per page. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/aljazeera/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.aljazeera.com/economy/",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type AlJazeeraSearch = {
  results?: {
    url?: string;
    title?: string;
  }[];
  pagination?: {
    next?: unknown;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://www.aljazeera.com/economy/",
});

const response = await fetch(`https://api.piloterr.com/v2/aljazeera/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as AlJazeeraSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/aljazeera/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.aljazeera.com/economy/"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "url": "https://www.aljazeera.com/economy/2026/12/28/chinas-economy-is-entering-2027-burdened-by-consumers-who-wont-spend",
      "title": "China’s economy is entering 2027 burdened by consumers who won’t spend"
    },
    {
      "url": "https://www.aljazeera.com/economy/2026/12/28/singapore-charges-megaspeed-with-illegally-transferring-nvidia-chips",
      "title": "Singapore charges Megaspeed with illegally transferring Nvidia chips"
    }
  ],
  "pagination": {
    "next": null,
    "page": 1,
    "per_page": 16,
    "total_pages": 1,
    "total_results": 16
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Links found, each with title and url, and image_url when the page shows one. |
| `results[].url` | string |  |
| `results[].title` | string |  |
| `pagination` | object | Paging data: page, per_page, total_results, total_pages and next. |
| `pagination.next` | null |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Article | Search |
|---|---|---|
| cURL (Bash) | [`article`](examples/curl/article.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`article`](examples/php/article.php) | [`search`](examples/php/search.php) |
| C# | [`article`](examples/csharp/Article.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`article`](examples/go/article.go) | [`search`](examples/go/search.go) |
| Java | [`article`](examples/java/ArticleExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`article`](examples/ruby/article.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`article`](examples/nodejs/article.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Media monitoring** — Track mentions of your brand, competitors or topics as soon as stories are published.
- **News aggregation** — Build feeds and digests from front pages, sections and keyword searches.
- **NLP & sentiment analysis** — Run classification, entity extraction or sentiment models on clean article text.
- **Market intelligence** — Follow sector news for research, alerts and reports.
- **LLM grounding** — Feed AI agents and RAG pipelines with fresh, structured articles.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Al Jazeera plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=aljazeera-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Al Jazeera?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice. Article text is usually protected by copyright: monitoring headlines and links is common, but republishing full articles generally requires the publisher's permission.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/aljazeera/article` **100**, `/v2/aljazeera/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=aljazeera-scraper) for plans.

### What data does the Al Jazeera API return?

Each endpoint returns structured JSON: **Al Jazeera Article** — `url`, `title`, `authors`, `image_url`, `paragraphs`, `updated_at`; **Al Jazeera Search** — `results[]`, `results[].url`, `results[].title`, `pagination`, `pagination.next`, `pagination.page`.

### How do I paginate Al Jazeera results?

Use the `page` parameter and keep requesting while the response indicates more results.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use Piloterr from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@piloterr/sdk`](https://www.npmjs.com/package/@piloterr/sdk) | `npm install @piloterr/sdk` |
| Python | [`piloterr`](https://pypi.org/project/piloterr/) | `pip install piloterr` |
| Go | [`piloterr-go`](https://pkg.go.dev/github.com/piloterr/piloterr-go) | `go get github.com/piloterr/piloterr-go` |
| .NET | [`Piloterr`](https://www.nuget.org/packages/Piloterr) | `dotnet add package Piloterr` |
| Ruby | [`piloterr`](https://rubygems.org/gems/piloterr) | `gem install piloterr` |
| PHP | [`piloterr/sdk`](https://packagist.org/packages/piloterr/sdk) | `composer require piloterr/sdk` |
| Java | [`piloterr-java`](https://github.com/piloterr/piloterr-java) | build from source, see its README |
| CLI | [`@piloterr/cli`](https://www.npmjs.com/package/@piloterr/cli) | `npm install -g @piloterr/cli` |
| MCP server | [`@piloterr/mcp`](https://www.npmjs.com/package/@piloterr/mcp) | `npx -y @piloterr/mcp` |

## Related scrapers

- [20 Minutes Scraper API](https://github.com/piloterr/20minutes-scraper)
- [ABC News Australia Scraper API](https://github.com/piloterr/abcnetau-scraper)
- [Actu-Environnement Scraper API](https://github.com/piloterr/actuenvironnement-scraper)
- [Al-Monitor Scraper API](https://github.com/piloterr/almonitor-scraper)
- [Ars Technica Scraper API](https://github.com/piloterr/arstechnica-scraper)
- [The Asahi Shimbun Scraper API](https://github.com/piloterr/asahi-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=aljazeera-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=aljazeera-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=aljazeera-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=aljazeera-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Al Jazeera is a trademark of its respective owner. This repository is not affiliated with or endorsed by Al Jazeera. Examples are released under the MIT license.</sub>

<p align="center">
  <a href="https://www.piloterr.com"><img src="images/banner.png" alt="Poshmark Scraper API by Piloterr – scrape Poshmark data as JSON" width="100%"></a>
</p>

# Poshmark Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Poshmark Scraper API** lets you extract public data from Poshmark as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Poshmark Product API** — Get one Poshmark listing from its URL or listing id.
- **Poshmark Search API** — List Poshmark listings for a keyword or a search URL.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Poshmark Product API](#poshmark-product-api) | `/v2/poshmark/product` | 100 | Get one Poshmark listing from its URL or listing id. |
| [Poshmark Search API](#poshmark-search-api) | `/v2/poshmark/search` | 100 | List Poshmark listings for a keyword or a search URL. |

## Table of contents

- [How it works](#how-it-works)
- [Poshmark Product API](#poshmark-product-api)
- [Poshmark Search API](#poshmark-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Poshmark Product API

Get one Poshmark listing from its URL or listing id.

`GET | POST https://api.piloterr.com/v2/poshmark/product` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Listing URL or a 24-character listing id. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/poshmark/product",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://poshmark.com/listing/Nike-Football-Tshirt-6b1e751ace5b0aa5cc208c71",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type PoshmarkProduct = {
  id?: string;
  url?: string;
  name?: string;
  size?: string;
  brand?: string;
  image?: string;
  likes?: number;
  price?: number;
  colors?: string[];
  seller?: string;
  status?: string;
  category?: string;
  currency?: string;
  in_stock?: boolean;
  condition?: string;
  department?: string;
  description?: string;
  published_at?: string;
  price_display?: string;
  original_price?: number;
  original_price_display?: string;
};

const params = new URLSearchParams({
  "query": "https://poshmark.com/listing/Nike-Football-Tshirt-6b1e751ace5b0aa5cc208c71",
});

const response = await fetch(`https://api.piloterr.com/v2/poshmark/product?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PoshmarkProduct;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/poshmark/product
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://poshmark.com/listing/Nike-Football-Tshirt-6b1e751ace5b0aa5cc208c71"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "6b1e751ace5b0aa5cc208c71",
  "url": "https://poshmark.com/listing/Nike-Football-Tshirt-6b1e751ace5b0aa5cc208c71",
  "name": "Nike Football T-shirt",
  "size": "M",
  "brand": "Nike",
  "image": "https://di2ponv0v5otw.cloudfront.net/posts/2026/12/13/6b1e751ace5b0aa5cc208c71/m_6b1e751a28951f5c33bc0b5b.jpeg",
  "likes": 0,
  "price": 13,
  "colors": [
    "Black",
    "Red"
  ],
  "seller": "example",
  "status": "published",
  "category": "Shirts",
  "currency": "USD",
  "in_stock": true,
  "condition": "used",
  "department": "Men",
  "description": "Men’s medium. Nike T-shirt. Black. Good condition.",
  "published_at": "2026-12-13T02:36:11-08:00",
  "price_display": "$13",
  "original_price": 25,
  "original_price_display": "$25"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string |  |
| `url` | string |  |
| `name` | string |  |
| `size` | string |  |
| `brand` | string |  |
| `image` | string |  |
| `likes` | integer |  |
| `price` | integer |  |
| `colors` | string[] |  |
| `seller` | string |  |
| `status` | string |  |
| `category` | string |  |
| `currency` | string |  |
| `in_stock` | boolean |  |
| `condition` | string |  |
| `department` | string |  |
| `description` | string |  |
| `published_at` | string |  |
| `price_display` | string |  |
| `original_price` | integer |  |
| `original_price_display` | string |  |

## Poshmark Search API

List Poshmark listings for a keyword or a search URL.

`GET | POST https://api.piloterr.com/v2/poshmark/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Keyword or a Poshmark search URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/poshmark/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "nike",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type PoshmarkSearch = {
  results?: {
    id?: string;
    url?: string;
    name?: string;
    size?: string;
    brand?: string;
    image?: string;
    likes?: number;
    price?: number;
    seller?: string;
    status?: string;
    category?: string;
    currency?: string;
    in_stock?: boolean;
    department?: string;
    published_at?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: unknown;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "nike",
});

const response = await fetch(`https://api.piloterr.com/v2/poshmark/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as PoshmarkSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/poshmark/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "nike"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "6b1a99de046d1f5bd9d5403d",
      "url": "https://poshmark.com/listing/Nike-Mind-001-6b1a99de046d1f5bd9d5403d",
      "name": "Nike Mind 001",
      "size": "US 8",
      "brand": "Nike",
      "image": "https://di2ponv0v5otw.cloudfront.net/posts/2026/12/10/6b1a99de046d1f5bd9d5403d/l_6b1a9a0d192125b836fcf600.jpg",
      "likes": 5,
      "price": 135,
      "seller": "example",
      "status": "published",
      "category": "Shoes",
      "currency": "USD",
      "in_stock": true,
      "department": "Women",
      "published_at": "2026-12-10T04:26:17-08:00",
      "price_display": "$135"
    }
  ],
  "pagination": {
    "next": "https://poshmark.com/search?query=nike&type=listings&max_id=ENC_eyJtYXhfaWRzIjpbNDksMSwxXSwibWF4X2lkX3NjaGVtZSI6Im9yZyIsInBhZ2VfbnVtIjoyL…",
    "page": 1,
    "per_page": 48,
    "total_pages": null,
    "total_results": 4804802
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] |  |
| `results[].id` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].size` | string |  |
| `results[].brand` | string |  |
| `results[].image` | string |  |
| `results[].likes` | integer |  |
| `results[].price` | integer |  |
| `results[].seller` | string |  |
| `results[].status` | string |  |
| `results[].category` | string |  |
| `results[].currency` | string |  |
| `results[].in_stock` | boolean |  |
| `results[].department` | string |  |
| `results[].published_at` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object |  |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | null |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Product | Search |
|---|---|---|
| cURL (Bash) | [`product`](examples/curl/product.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`product`](examples/php/product.php) | [`search`](examples/php/search.php) |
| C# | [`product`](examples/csharp/Product.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`product`](examples/go/product.go) | [`search`](examples/go/search.go) |
| Java | [`product`](examples/java/ProductExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`product`](examples/ruby/product.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`product`](examples/nodejs/product.mjs) | [`search`](examples/nodejs/search.mjs) |

## Practical use cases

- **Listing monitoring** — Get alerted when new ads matching your criteria are published.
- **Price benchmarks** — Compute market prices per model, category or location.
- **Sourcing** — Find stock, vehicles, parts or equipment faster than manual browsing.
- **Market analytics** — Measure supply, turnover and pricing trends over time.
- **Data products** — Feed valuation models and dashboards with structured listings.

## Why Piloterr?

- **No infrastructure** — no proxies, headless browsers or CAPTCHA solving to run yourself.
- **Structured JSON** — stable, documented fields instead of brittle HTML selectors.
- **Pay per request** — transparent credit cost per endpoint, failed requests are retried for you.
- **One API key, hundreds of sources** — Poshmark plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Poshmark?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/poshmark/product` **100**, `/v2/poshmark/search` **100**. See the [Piloterr website](https://www.piloterr.com) for plans.

### What data does the Poshmark API return?

Each endpoint returns structured JSON: **Poshmark Product** — `id`, `url`, `name`, `size`, `brand`, `image`; **Poshmark Search** — `results[]`, `results[].id`, `results[].url`, `results[].name`, `results[].size`, `results[].brand`.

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

- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Automobile.tn Scraper API](https://github.com/piloterr/automobiletn-scraper)
- [Autoplius Scraper API](https://github.com/piloterr/autoplius-scraper)
- [AutoScout24 Scraper API](https://github.com/piloterr/autoscout24-scraper)
- [Autotalli Scraper API](https://github.com/piloterr/autotalli-scraper)
- [Autotrader Scraper API](https://github.com/piloterr/autotrader-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library).
- 🔑 [Get your API key](https://app.piloterr.com).

---

<p align="center">
  <a href="https://www.piloterr.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Poshmark is a trademark of its respective owner. This repository is not affiliated with or endorsed by Poshmark. Examples are released under the MIT license.</sub>

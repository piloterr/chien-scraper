<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=chien-scraper"><img src="images/banner.png" alt="Chien.com Scraper API by Piloterr – scrape Chien.com data as JSON" width="100%"></a>
</p>

# Chien.com Scraper API

[![Discord](https://img.shields.io/badge/Discord-Join%20the%20community-5865F2?logo=discord&logoColor=white)](https://discord.gg/CFj3ph8aHU) [![Get API key](https://img.shields.io/badge/Piloterr-Get%20a%20free%20API%20key-111827)](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=chien-scraper) [![API docs](https://img.shields.io/badge/Docs-OpenAPI-0EA5E9)](https://app.piloterr.com/openapi) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **Piloterr Chien.com Scraper API** lets you extract public data from Chien.com as **clean, structured JSON** — no proxies, headless browsers or HTML parsing to maintain. Endpoints available in production:

- **Chien.com Ad API** — Read one Chien.com dog ad: price, breed, birth date, pedigree, vaccination, description, photos and seller.
- **Chien.com Search API** — Dogs and puppies for sale on Chien.com, one result page at a time: price, breed, sex, place, seller type and photo.

Use it for listing monitoring, price benchmarks, stock sourcing or market analytics on second-hand and vehicle marketplaces.

| Endpoint | Path | Credits | What you get |
|---|---|---|---|
| [Chien.com Ad API](#chiencom-ad-api) | `/v2/chien/ad` | 100 | Read one Chien.com dog ad |
| [Chien.com Search API](#chiencom-search-api) | `/v2/chien/search` | 100 | Dogs and puppies for sale on Chien.com, one result page at a time |

## Table of contents

- [How it works](#how-it-works)
- [Chien.com Ad API](#chiencom-ad-api)
- [Chien.com Search API](#chiencom-search-api)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Practical use cases](#practical-use-cases)
- [Why Piloterr?](#why-piloterr)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related scrapers](#related-scrapers)
- [Support](#support)

## How it works

1. **Create a free Piloterr account** and copy your API key from the [dashboard](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=chien-scraper).
2. **Send a `GET` (or `POST`) request** to `https://api.piloterr.com/v2/...` with the header `x-api-key: YOUR_API_KEY`.
3. **Receive structured JSON** — Piloterr handles rendering, proxies, retries and parsing.

```bash
export PILOTERR_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

> Every endpoint accepts both `GET` (query string) and `POST` (JSON body with the same fields).

## Chien.com Ad API

Read one Chien.com dog ad: price, breed, birth date, pedigree, vaccination, description, photos and seller.

`GET | POST https://api.piloterr.com/v2/chien/ad` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Chien.com ad URL. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/chien/ad",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.chien.com/annonces/france-73/chiots-eurasier-lof-a-vendre-489926.php",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ChienComAd = {
  id?: string;
  sex?: string;
  url?: string;
  name?: string;
  breed?: string;
  image?: string;
  price?: number;
  images?: string[];
  currency?: string;
  location?: string;
  neutered?: boolean;
  pedigree?: string;
  posted_on?: string;
  birth_date?: string;
  vaccinated?: boolean;
  description?: string;
  seller_name?: string;
  seller_type?: string;
  price_display?: string;
  identification?: string;
};

const params = new URLSearchParams({
  "query": "https://www.chien.com/annonces/france-73/chiots-eurasier-lof-a-vendre-489926.php",
});

const response = await fetch(`https://api.piloterr.com/v2/chien/ad?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ChienComAd;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/chien/ad
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.chien.com/annonces/france-73/chiots-eurasier-lof-a-vendre-489926.php"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "id": "490170",
  "sex": "3 mâles & 5 femelles",
  "url": "https://www.chien.com/annonces/france-73/chiots-rhodesian-ridgeback-a-vendre-490170.php",
  "name": "Chiots Rhodesian Ridgeback à vendre",
  "breed": "Rhodesian Ridgeback",
  "image": "https://upload.chien.com/upload_global/22/490170-486026.jpg",
  "price": null,
  "images": [
    "https://upload.chien.com/upload_global/22/490170-486026.jpg",
    "https://upload.chien.com/upload_global/22/490170-486027.jpg"
  ],
  "currency": "EUR",
  "location": "31290 Beauteville, France",
  "neutered": false,
  "pedigree": "Non",
  "posted_on": "13 décembre 2026",
  "birth_date": "16 septembre 2026",
  "vaccinated": true,
  "description": "D'adorables chiots Rhodesian Ridgeback, également appelés Chien de Rhodésie à Crête Dorsale sont à vendre.",
  "seller_name": "example",
  "seller_type": "Pro",
  "price_display": "1000 à 1200 €",
  "identification": "250568781764161 (mère)"
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `id` | string | Ad number on Chien.com. |
| `sex` | string | Number of males and females. |
| `url` | string | URL of the ad page. |
| `name` | string | Ad title. |
| `breed` | string | Breed or type of dog. |
| `image` | string | Main photo URL. |
| `price` | number | Price in euros, null for a range. |
| `images` | string[] | Photo URLs. |
| `currency` | string | Currency code. |
| `location` | string | Address shown for the advertiser. |
| `neutered` | boolean | Whether the ad says neutered. |
| `pedigree` | string | Pedigree answer of the ad. |
| `posted_on` | string | Publication date, as written in French. |
| `birth_date` | string | Birth date, as written in French. |
| `vaccinated` | boolean | Whether the ad says vaccinated. |
| `description` | string | Ad text. |
| `seller_name` | string | Name of the advertiser. |
| `seller_type` | string | Status of the advertiser, for example Pro or Particulier. |
| `price_display` | string | Price as written in the ad. |
| `identification` | string | Identification number shown by the ad. |

## Chien.com Search API

Dogs and puppies for sale on Chien.com, one result page at a time: price, breed, sex, place, seller type and photo.

`GET | POST https://api.piloterr.com/v2/chien/search` · **100 credits per request** · [Full reference](https://app.piloterr.com/openapi)

### Request parameters

| Parameter | Type | Required | Description |
|---|---|---|---|
| `query` | string | ✅ | Address of a Chien.com list page under /annonces/. A text that is not a web address opens the first page of the general dogs-for-sale list and is not used as a filter. |

### Python example

```python
import json
import os
import requests

response = requests.get(
    "https://api.piloterr.com/v2/chien/search",
    headers={"x-api-key": os.environ["PILOTERR_API_KEY"]},
    params={
        "query": "https://www.chien.com/annonces/1-0-0-0-0-0-0-vente-chien-1.php",
    },
    timeout=120,
)
response.raise_for_status()
data = response.json()

print(json.dumps(data, indent=2, ensure_ascii=False)[:2000])
```

### TypeScript example

```typescript
type ChienComSearch = {
  results?: {
    id?: string;
    sex?: string;
    url?: string;
    name?: string;
    breed?: string;
    image?: string;
    price?: number;
    summary?: string;
    currency?: string;
    location?: string;
    seller_type?: string;
    price_display?: string;
  }[];
  pagination?: {
    next?: string;
    page?: number;
    per_page?: number;
    total_pages?: number;
    total_results?: number;
  };
};

const params = new URLSearchParams({
  "query": "https://www.chien.com/annonces/1-0-0-0-0-0-0-vente-chien-1.php",
});

const response = await fetch(`https://api.piloterr.com/v2/chien/search?${params}`, {
  headers: { "x-api-key": process.env.PILOTERR_API_KEY! },
});
if (!response.ok) throw new Error(`Piloterr error ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ChienComSearch;

console.log(JSON.stringify(data, null, 2).slice(0, 2000));
```

<details>
<summary><b>POST variant</b></summary>

```http
POST https://api.piloterr.com/v2/chien/search
x-api-key: YOUR_API_KEY
Content-Type: application/json

{"query": "https://www.chien.com/annonces/1-0-0-0-0-0-0-vente-chien-1.php"}
```
</details>

### Output example

Example response from the API reference, abridged — real values depend on the page you scrape.

```json
{
  "results": [
    {
      "id": "494119",
      "sex": "2 mâles",
      "url": "https://www.chien.com/annonces/france-73/chiots-males-de-type-cocker-anglais-a-vendre-494119.php",
      "name": "Chiots mâles de type Cocker Anglais à vendre",
      "breed": "Cockers Anglais",
      "image": "https://upload.chien.com/upload_global/22/494119-502879.jpg",
      "price": 1000,
      "summary": "1 adorable chiots de type Cocker Anglais, nés le 5 novembre 2026, à la recherche de sa future famille. Il y a : - 1 mâle noir. Avec leurs…",
      "currency": "EUR",
      "location": "France",
      "seller_type": "Pro",
      "price_display": "1000 €"
    },
    {
      "id": "450782",
      "sex": "2 femelles",
      "url": "https://www.chien.com/annonces/france-73/chiots-chihuahua-450782.php",
      "name": "Chiots Chihuahua",
      "breed": "Chihuahuas",
      "image": "https://upload.chien.com/upload_global/22/450782-502639.jpg",
      "price": null,
      "summary": "Paco, Pony & Co vous présentent ses chiots chihuahua LOF et non LOF, nés au sein de notre petit élevage de chihuahua professionnel aux mé…",
      "currency": "EUR",
      "location": "Yonne, France",
      "seller_type": "Pro",
      "price_display": "800 à 2600 €"
    }
  ],
  "pagination": {
    "next": "https://www.chien.com/annonces/1-0-0-0-0-0-0-vente-chien-2.php",
    "page": 1,
    "per_page": 20,
    "total_pages": 345,
    "total_results": 22961
  }
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `results[]` | object[] | Ads of the page: id, name, url, price, price_display, currency, breed, sex, location, seller_type, summary, image. |
| `results[].id` | string |  |
| `results[].sex` | string |  |
| `results[].url` | string |  |
| `results[].name` | string |  |
| `results[].breed` | string |  |
| `results[].image` | string |  |
| `results[].price` | integer |  |
| `results[].summary` | string |  |
| `results[].currency` | string |  |
| `results[].location` | string |  |
| `results[].seller_type` | string |  |
| `results[].price_display` | string |  |
| `pagination` | object | page, per_page, total_results, total_pages and next, the address of the next page. |
| `pagination.next` | string |  |
| `pagination.page` | integer |  |
| `pagination.per_page` | integer |  |
| `pagination.total_pages` | integer |  |
| `pagination.total_results` | integer |  |

## Code examples in other languages

Ready-to-run examples live in the [`examples/`](examples) folder. Each one reads your key from the `PILOTERR_API_KEY` environment variable.

| Language | Ad | Search |
|---|---|---|
| cURL (Bash) | [`ad`](examples/curl/ad.sh) | [`search`](examples/curl/search.sh) |
| PHP | [`ad`](examples/php/ad.php) | [`search`](examples/php/search.php) |
| C# | [`ad`](examples/csharp/Ad.cs) | [`search`](examples/csharp/Search.cs) |
| Go | [`ad`](examples/go/ad.go) | [`search`](examples/go/search.go) |
| Java | [`ad`](examples/java/AdExample.java) | [`search`](examples/java/SearchExample.java) |
| Ruby | [`ad`](examples/ruby/ad.rb) | [`search`](examples/ruby/search.rb) |
| Node.js | [`ad`](examples/nodejs/ad.mjs) | [`search`](examples/nodejs/search.mjs) |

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
- **One API key, hundreds of sources** — Chien.com plus many other e-commerce, search and company data endpoints in the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=chien-scraper).
- **Any language** — plain HTTPS + JSON, with examples for Python, TypeScript, cURL, PHP, C#, Go, Java, Ruby and Node.js.
- **Run it over a list** — [Piloterr Dataflow](https://github.com/piloterr/dataflow) calls this API for every row of a CSV or a list, once or on a schedule, and returns the results as a file, an alert or a webhook.

## FAQ

### Is it legal to scrape Chien.com?

Collecting publicly available data is generally allowed in many jurisdictions, but rules depend on your country, the data you collect and how you use it. Avoid personal data unless you have a lawful basis, respect the website's terms where they apply, and get legal advice for your specific use case. This is not legal advice.

### Do I need proxies or a headless browser?

No. Piloterr handles rendering, proxy rotation and retries on its side. You only send an HTTPS request with your `x-api-key` header and receive JSON.

### How much does a request cost?

Credits per call: `/v2/chien/ad` **100**, `/v2/chien/search` **100**. See the [Piloterr website](https://www.piloterr.com?utm_source=github&utm_medium=referral&utm_campaign=chien-scraper) for plans.

### What data does the Chien.com API return?

Each endpoint returns structured JSON: **Chien.com Ad** — `id`, `sex`, `url`, `name`, `breed`, `image`; **Chien.com Search** — `results[]`, `results[].id`, `results[].sex`, `results[].url`, `results[].name`, `results[].breed`.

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

- [Agriaffaires Scraper API](https://github.com/piloterr/agriaffaires-scraper)
- [AllKeyShop Scraper API](https://github.com/piloterr/allkeyshop-scraper)
- [Amber Scraper API](https://github.com/piloterr/amberstudent-scraper)
- [Aqar Scraper API](https://github.com/piloterr/aqar-scraper)
- [Arabam Scraper API](https://github.com/piloterr/arabam-scraper)
- [Artnet Scraper API](https://github.com/piloterr/artnet-scraper)
- [All Piloterr scrapers on GitHub](https://github.com/piloterr)

## Support

- 💬 Join the [Piloterr Discord](https://discord.gg/CFj3ph8aHU) to ask questions and share what you build.
- 📚 Browse the [API reference (OpenAPI)](https://app.piloterr.com/openapi) and the [Piloterr library](https://www.piloterr.com/library?utm_source=github&utm_medium=referral&utm_campaign=chien-scraper).
- 🔑 [Get your API key](https://app.piloterr.com/register?utm_source=github&utm_medium=referral&utm_campaign=chien-scraper).

---

<p align="center">
  <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=chien-scraper">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="Piloterr" height="32">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.piloterr.com?utm_source=github&amp;utm_medium=referral&amp;utm_campaign=chien-scraper">Piloterr</a> — web scraping APIs for e-commerce, search, real estate and more, one API key.</sub>
</p>

<sub>Chien.com is a trademark of its respective owner. This repository is not affiliated with or endorsed by Chien.com. Examples are released under the MIT license.</sub>

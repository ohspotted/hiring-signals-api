<p align="center">
  <a href="https://www.ohspotted.com"><img src="images/banner.png" alt="Hiring Signals API by OhSpotted" width="100%"></a>
</p>

# Hiring Signals API

[![Get API key](https://img.shields.io/badge/OhSpotted-Get%20an%20API%20key-111827)](https://www.ohspotted.com/signup) [![API docs](https://img.shields.io/badge/Docs-API%20reference-0EA5E9)](https://www.ohspotted.com/docs) [![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)

The **OhSpotted Hiring Signals API** follows company pages and job posts and tells you when a company starts or stops hiring, opens or closes a job, or its headcount changes.

- **Follow a Company's Hiring** — Adds a company page, job post or profile to the list.
- **Read New Hiring Signals** — The signals found on every page of the list since each was added, newest first: the same as The Tea in the app, your own news (keywords, quiet pages) and the new decision makers included.
- **Hiring History of a Company** — The signals found on one page since the account added it, newest first.

Use it for recruiting, staffing sales, talent intelligence and spotting growing companies early.

| Endpoint | Request | Cost |
|---|---|---|
| [Follow a Company's Hiring](#follow-a-companys-hiring) | `POST /targets` | 3 credits a day per company page |
| [Read New Hiring Signals](#read-new-hiring-signals) | `GET /signals` | No credit |
| [Hiring History of a Company](#hiring-history-of-a-company) | `GET /targets/{id}/signals` | No credit |

## Table of contents

- [How it works](#how-it-works)
- [Follow a Company's Hiring](#follow-a-companys-hiring)
- [Read New Hiring Signals](#read-new-hiring-signals)
- [Hiring History of a Company](#hiring-history-of-a-company)
- [Code examples in other languages](#code-examples-in-other-languages)
- [Use cases](#use-cases)
- [Why OhSpotted?](#why-ohspotted)
- [FAQ](#faq)
- [Official SDKs](#official-sdks)
- [Related repositories](#related-repositories)
- [Support](#support)

## How it works

1. **[Create an OhSpotted account](https://www.ohspotted.com/signup)** and copy your API key from [your account](https://www.ohspotted.com/app#api).
2. **Call `https://www.ohspotted.com/api/v1`** with the header `Authorization: Bearer YOUR_API_KEY`.
3. **Use the result** in your app, or read the morning's changes in OhSpotted's daily email.

```bash
export OHSPOTTED_API_KEY="your-api-key"
pip install requests        # Python
# TypeScript: Node.js 18+ (native fetch), run with `npx tsx file.ts`
```

## Follow a Company's Hiring

Adds a company page, job post or profile to the list. The first read happens shortly after, usually within minutes, and only takes the starting picture: signals are what changes after it, once a day. Needs the credits of one read (2 for a profile, 3 for a company page, 1 for a job).

`POST https://www.ohspotted.com/api/v1/targets` · **3 credits a day per company page** · [API reference](https://www.ohspotted.com/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `url` | body | string | ✅ | The page's address, as copied from a browser (with or without https and www) |

### Python example

```python
import os

import requests

API_KEY = os.environ["OHSPOTTED_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.post(
    "https://www.ohspotted.com/api/v1/targets",
    headers=HEADERS,
    json={'url': 'https://www.linkedin.com/company/microsoft'},
    timeout=120,
)
response.raise_for_status()

with open("follow-company.png", "wb") as f:
    f.write(response.content)
print("Saved follow-company.png", len(response.content), "bytes")
```

### TypeScript example

```typescript
import { writeFile } from "node:fs/promises";

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY!}`, "Content-Type": "application/json" };

const response = await fetch("https://www.ohspotted.com/api/v1/targets", {
  method: "POST",
  headers,
  body: JSON.stringify({
  "url": "https://www.linkedin.com/company/microsoft"
}),
});
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

await writeFile("follow-company.png", Buffer.from(await response.arrayBuffer()));
console.log("Saved follow-company.png");
```

### Output

The response body is the generated file (saved as `follow-company.png` in every example). Error responses are JSON with an explanatory message.

## Read New Hiring Signals

The signals found on every page of the list since each was added, newest first: the same as The Tea in the app, your own news (keywords, quiet pages) and the new decision makers included. For a period, with the post radars' posts and who engaged too, use GET /signals/export.

`GET https://www.ohspotted.com/api/v1/signals` · **No credit** · [API reference](https://www.ohspotted.com/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `limit` | query | integer | — | Signals returned, newest first |
| `unread` | query | integer (`0`, `1`) | — | 1 (or true) for the signals not seen yet only; 0 (the default) for all of them |

### Python example

```python
import os

import requests

API_KEY = os.environ["OHSPOTTED_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.ohspotted.com/api/v1/signals",
    headers=HEADERS,
    params={
        "limit": "50",
        "unread": "1",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type ReadNewHiringSignals = {
  signals?: {
    id?: string;
    target_id?: string;
    target_name?: string;
    target_url?: string;
    kind?: string;
    importance?: number;
    before?: string;
    after?: string;
    link?: string;
    occurred_at?: string;
    unread?: boolean;
  }[];
  unread_total?: number;
  radar_unread_total?: number;
};

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "limit": "50",
  "unread": "1",
});

const response = await fetch(`https://www.ohspotted.com/api/v1/signals?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as ReadNewHiringSignals;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "signals": [
    {
      "id": "0b8f6a1e-3c1d-4f43-8f5e-7a9a2d6c4e10",
      "target_id": "5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
      "target_name": "Globex",
      "target_url": "https://www.linkedin.com/company/globex",
      "kind": "headcount_changed",
      "importance": 3,
      "before": "1,001-5,000 employees",
      "after": "5,001-10,000 employees",
      "link": "https://www.linkedin.com/company/globex",
      "occurred_at": "2026-12-01T07:12:00.000Z",
      "unread": true
    }
  ],
  "unread_total": 1,
  "radar_unread_total": 2
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `signals[]` | object[] |  |
| `signals[].id` | string |  |
| `signals[].target_id` | string | The target it was found on |
| `signals[].target_name` | string | That page's name; null before a read |
| `signals[].target_url` | string | That page's canonical address |
| `signals[].kind` | string | What changed. new_post: A new post (after: its start; link: the post). position_changed: A new position (before and after: the positions). headline_changed: A n |
| `signals[].importance` | integer | 1: small news. 2: worth a look. 3: the kind of change you want to hear about quickly. |
| `signals[].before` | string | The previous value, when there is one |
| `signals[].after` | string | The new value, or what is new (a post's start) |
| `signals[].link` | string | Where to see it |
| `signals[].occurred_at` | string | When it happened if the page says it, else when it was noticed |
| `signals[].unread` | boolean | Found after the account last looked at the target |
| `unread_total` | integer | Unread signals of what is read (the page, or the whole list), whatever limit and unread leave out |
| `radar_unread_total` | integer | Unread posts of the list's post radars (GET /radars/posts), so one call counts everything new |

## Hiring History of a Company

The signals found on one page since the account added it, newest first. A signal is a change between two daily reads: nothing is found between them, and a change made and undone between two reads is never seen.

`GET https://www.ohspotted.com/api/v1/targets/{id}/signals` · **No credit** · [API reference](https://www.ohspotted.com/docs)

### Request parameters

| Parameter | In | Type | Required | Description |
|---|---|---|---|---|
| `id` | path | string | ✅ | id returned when the page was added |
| `limit` | query | integer | — | Signals returned, newest first |
| `unread` | query | integer (`0`, `1`) | — | 1 (or true) for the signals not seen yet only; 0 (the default) for all of them |

### Python example

```python
import os

import requests

API_KEY = os.environ["OHSPOTTED_API_KEY"]
HEADERS = {"Authorization": f"Bearer {API_KEY}"}

response = requests.get(
    "https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1/signals",
    headers=HEADERS,
    params={
        "limit": "50",
    },
    timeout=120,
)
response.raise_for_status()

data = response.json()
print(data)
```

### TypeScript example

```typescript
type HiringHistoryOfACompany = {
  signals?: {
    id?: string;
    target_id?: string;
    target_name?: string;
    target_url?: string;
    kind?: string;
    importance?: number;
    before?: string;
    after?: string;
    link?: string;
    occurred_at?: string;
    unread?: boolean;
  }[];
  unread_total?: number;
  radar_unread_total?: number;
};

const headers = { Authorization: `Bearer ${process.env.OHSPOTTED_API_KEY!}`, "Content-Type": "application/json" };

const params = new URLSearchParams({
  "limit": "50",
});

const response = await fetch(`https://www.ohspotted.com/api/v1/targets/5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1/signals?${params}`, { headers });
if (!response.ok) throw new Error(`HTTP ${response.status}: ${await response.text()}`);

const data = (await response.json()) as HiringHistoryOfACompany;
console.log(data);
```

### Output example

Example response from the API reference, abridged.

```json
{
  "signals": [
    {
      "id": "0b8f6a1e-3c1d-4f43-8f5e-7a9a2d6c4e10",
      "target_id": "5c1f2f7e-8f0b-4c7e-9a4d-0e51c1a6d2f1",
      "target_name": "Globex",
      "target_url": "https://www.linkedin.com/company/globex",
      "kind": "headcount_changed",
      "importance": 3,
      "before": "1,001-5,000 employees",
      "after": "5,001-10,000 employees",
      "link": "https://www.linkedin.com/company/globex",
      "occurred_at": "2026-12-01T07:12:00.000Z",
      "unread": true
    }
  ],
  "unread_total": 1,
  "radar_unread_total": 2
}
```

### Response fields

| Field | Type | Description |
|---|---|---|
| `signals[]` | object[] |  |
| `signals[].id` | string |  |
| `signals[].target_id` | string | The target it was found on |
| `signals[].target_name` | string | That page's name; null before a read |
| `signals[].target_url` | string | That page's canonical address |
| `signals[].kind` | string | What changed. new_post: A new post (after: its start; link: the post). position_changed: A new position (before and after: the positions). headline_changed: A n |
| `signals[].importance` | integer | 1: small news. 2: worth a look. 3: the kind of change you want to hear about quickly. |
| `signals[].before` | string | The previous value, when there is one |
| `signals[].after` | string | The new value, or what is new (a post's start) |
| `signals[].link` | string | Where to see it |
| `signals[].occurred_at` | string | When it happened if the page says it, else when it was noticed |
| `signals[].unread` | boolean | Found after the account last looked at the target |
| `unread_total` | integer | Unread signals of what is read (the page, or the whole list), whatever limit and unread leave out |
| `radar_unread_total` | integer | Unread posts of the list's post radars (GET /radars/posts), so one call counts everything new |

## Code examples in other languages

Ready-to-run examples live in [`examples/`](examples); each reads your key from `OHSPOTTED_API_KEY`.

| Language | `follow-company` | `hiring-signals` | `company-signals` |
|---|---|---|---|
| cURL (Bash) | [follow_company.sh](examples/curl/follow_company.sh) | [hiring_signals.sh](examples/curl/hiring_signals.sh) | [company_signals.sh](examples/curl/company_signals.sh) |
| PHP | [follow_company.php](examples/php/follow_company.php) | [hiring_signals.php](examples/php/hiring_signals.php) | [company_signals.php](examples/php/company_signals.php) |
| C# | [FollowCompany.cs](examples/csharp/FollowCompany.cs) | [HiringSignals.cs](examples/csharp/HiringSignals.cs) | [CompanySignals.cs](examples/csharp/CompanySignals.cs) |
| Go | [follow_company.go](examples/go/follow_company.go) | [hiring_signals.go](examples/go/hiring_signals.go) | [company_signals.go](examples/go/company_signals.go) |
| Java | [FollowCompanyExample.java](examples/java/FollowCompanyExample.java) | [HiringSignalsExample.java](examples/java/HiringSignalsExample.java) | [CompanySignalsExample.java](examples/java/CompanySignalsExample.java) |
| Ruby | [follow_company.rb](examples/ruby/follow_company.rb) | [hiring_signals.rb](examples/ruby/hiring_signals.rb) | [company_signals.rb](examples/ruby/company_signals.rb) |
| Node.js | [follow_company.mjs](examples/nodejs/follow_company.mjs) | [hiring_signals.mjs](examples/nodejs/hiring_signals.mjs) | [company_signals.mjs](examples/nodejs/company_signals.mjs) |

## Use cases

- **Staffing and recruiting** — Reach out to companies the day they start hiring.
- **Talent intelligence** — Follow how fast competitors grow their teams.
- **Growth spotting** — Find the companies of your market that are scaling.

## Why OhSpotted?

- **Follow pages, not feeds** — add a company page or a job post once; OhSpotted reads it every day and keeps only what changed.
- **Signals you can act on** — hiring started or stopped, headcount changed, jobs opened or closed, new posts, a new tagline or description, each with the value before and after.
- **Ranked by importance** — every signal is rated 1 (small news), 2 (worth a look) or 3 (the kind of change you want to hear about quickly).
- **Unread tracking built in** — read only what's new with `unread=1`, then mark it as seen.
- **The API is free to call** — credits only pay for the daily reads: 3 a day for a company page, 1 for a job post. Requests are counted per month: 200 on the free plan, 5,000 with a credit pack, 50,000 on Spotter and 500,000 on Signals.
- **Copy-paste examples** — Python and TypeScript in each README, 7 more languages in `examples/`.

## FAQ

### How do I authenticate?

[Create an OhSpotted account](https://www.ohspotted.com/signup), copy your API key from [your account](https://www.ohspotted.com/app#api) and send it as `Authorization: Bearer YOUR_API_KEY` with every request to `https://www.ohspotted.com/api/v1`. Keys start with `spt_`.

### How much does it cost?

`POST /targets`: 3 credits a day per company page, `GET /signals`: No credit, `GET /targets/{id}/signals`: No credit. The API itself isn't billed: what uses credits is reading the pages you follow, once a day (3 credits a day for a company page, 1 for a job post). The free plan includes 120 credits a month and 2 pages; the Spotter plan follows up to 200. See [OhSpotted pricing](https://www.ohspotted.com/pricing).

### What does the API return?

The response body is the file itself (image or document). Save it directly to disk or stream it to your storage — every example in this repository writes the file locally.

### Which signals are about hiring?

`hiring_on` and `hiring_off` when a company starts or stops hiring, `job_opened` and `job_closed` for job posts, `job_state_changed`, and `headcount_changed` when its team size moves.

### Can I follow a single job post?

Yes: add its address with `POST /targets`. A job post uses 1 credit a day.

### How often are pages read?

Once a day, never in real time. A signal is a change between two daily reads, so a change made and undone between two reads is never seen.

### What happens right after I follow a page?

The first read happens shortly after, usually within minutes, and only takes the starting picture. Signals are what changes after it.

### Which languages are supported?

Any language that can make an HTTP request. This README shows Python and TypeScript; the [`examples/`](examples) folder contains cURL, PHP, C#, Go, Java, Ruby and Node.js.

## Official SDKs

Use OhSpotted from your own language with a typed client:

| SDK | Package | Install |
| --- | --- | --- |
| Node.js | [`@ohspotted/sdk`](https://www.npmjs.com/package/@ohspotted/sdk) | `npm install @ohspotted/sdk` |
| Python | [`ohspotted`](https://pypi.org/project/ohspotted/) | `pip install ohspotted` |
| Go | [`ohspotted-go`](https://pkg.go.dev/github.com/ohspotted/ohspotted-go) | `go get github.com/ohspotted/ohspotted-go` |
| .NET | [`OhSpotted`](https://www.nuget.org/packages/OhSpotted) | `dotnet add package OhSpotted` |
| Ruby | [`ohspotted`](https://rubygems.org/gems/ohspotted) | `gem install ohspotted` |
| PHP | [`ohspotted/sdk`](https://packagist.org/packages/ohspotted/sdk) | `composer require ohspotted/sdk` |
| Java | [`ohspotted-java`](https://github.com/ohspotted/ohspotted-java) | build from source, see its README |
| CLI | [`@ohspotted/cli`](https://www.npmjs.com/package/@ohspotted/cli) | `npm install -g @ohspotted/cli` |
| MCP server | [`@ohspotted/mcp`](https://www.npmjs.com/package/@ohspotted/mcp) | `npx -y @ohspotted/mcp` |

## Related repositories

- [Company Monitoring API](https://github.com/ohspotted/company-monitoring-api)
- [Company Change Tracking API](https://github.com/ohspotted/company-change-tracking-api)
- [Sales Trigger Events API](https://github.com/ohspotted/sales-trigger-events-api)
- [All OhSpotted repositories](https://github.com/ohspotted)

## Support

- 📚 Read the [API reference](https://www.ohspotted.com/docs).
- ✉️ Write to [contact@ohspotted.com](mailto:contact@ohspotted.com).
- 🔑 [Get your API key](https://www.ohspotted.com/signup).

---

<p align="center">
  <a href="https://www.ohspotted.com">
    <picture>
      <source media="(prefers-color-scheme: dark)" srcset="images/logo-dark.svg">
      <img src="images/logo.svg" alt="OhSpotted" height="28">
    </picture>
  </a>
  <br>
  <sub>Built by <a href="https://www.ohspotted.com">OhSpotted</a>. Examples are released under the MIT license.</sub>
</p>

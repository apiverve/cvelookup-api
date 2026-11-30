# CVE Lookup API

CVE Lookup returns a vulnerability by its CVE id: description, status, dates, severity, CVSS score, CWE weaknesses and whether it is known to be exploited (CISA KEV). Search by product or vendor, filtered by severity or year. Paid plans add every CVSS vector (4.0, 3.1, 3.0, 2.0), affected products with version ranges, references, KEV due dates and ransomware use, and the EPSS exploit probability. Data is refreshed weekly, so a CVE can be up to a week behind NVD.

[![npm version](https://img.shields.io/npm/v/@apiverve/cvelookup.svg)](https://www.npmjs.com/package/@apiverve/cvelookup)

This is a JavaScript wrapper for the [CVE Lookup API](https://apiverve.com/marketplace/cvelookup?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Installation

Using npm:
```shell
npm install @apiverve/cvelookup
```

Using yarn:
```shell
yarn add @apiverve/cvelookup
```

---

## Configuration

Before using the CVE Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=npm&utm_medium=referral&utm_content=readme)

---

## Quick Start

[Get started with the Quick Start Guide](https://docs.apiverve.com/quickstart?utm_source=npm&utm_medium=referral&utm_content=readme)

The CVE Lookup API documentation is found here: [https://docs.apiverve.com/ref/cvelookup](https://docs.apiverve.com/ref/cvelookup?utm_source=npm&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```javascript
const cvelookupAPI = require('@apiverve/cvelookup');
const api = new cvelookupAPI({
    api_key: '[YOUR_API_KEY]'
});
```

---

## Usage

---

### Perform Request

Using the API is simple. All you have to do is make a request. The API will return a response with the data you requested.

```javascript
var query = {
  cve: "CVE-2021-44228",
  product: "log4j",
  vendor: "apache",
  severity: "critical",
  year: 2024,
  exploited: true,
  limit: 10,
  page: 1
};

api.execute(query, function (error, data) {
    if (error) {
        return console.error(error);
    } else {
        console.log(data);
    }
});
```

---

### Using Promises

You can also use promises to make requests. The API returns a promise that you can use to handle the response.

```javascript
var query = {
  cve: "CVE-2021-44228",
  product: "log4j",
  vendor: "apache",
  severity: "critical",
  year: 2024,
  exploited: true,
  limit: 10,
  page: 1
};

api.execute(query)
    .then(data => {
        console.log(data);
    })
    .catch(error => {
        console.error(error);
    });
```

---

### Using Async/Await

You can also use async/await to make requests. The API returns a promise that you can use to handle the response.

```javascript
async function makeRequest() {
    var query = {
  cve: "CVE-2021-44228",
  product: "log4j",
  vendor: "apache",
  severity: "critical",
  year: 2024,
  exploited: true,
  limit: 10,
  page: 1
};

    try {
        const data = await api.execute(query);
        console.log(data);
    } catch (error) {
        console.error(error);
    }
}
```

---

## Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "cveId": "CVE-2021-44228",
    "status": "Analyzed",
    "published": "2021-12-10T10:15:09",
    "lastModified": "2026-08-11T19:33:44",
    "description": "Apache Log4j2 2.0-beta9 through 2.15.0 (excluding security releases 2.12.2, 2.12.3, and 2.3.1) JNDI features used in configuration, log messages, and parameters do not protect against attacker controlled LDAP and other JNDI related endpoints. An attacker who can control log messages or log message parameters can execute arbitrary code loaded from LDAP servers when message lookup substitution is enabled. From log4j 2.15.0, this behavior has been disabled by default. From version 2.16.0 (along with 2.12.2, 2.12.3, and 2.3.1), this functionality has been completely removed. Note that this vulnerability is specific to log4j-core and does not affect log4net, log4cxx, or other Apache Logging Services projects.",
    "severity": "critical",
    "cvssScore": 10,
    "cvssVersion": "3.1",
    "cwes": [
      "CWE-20",
      "CWE-400",
      "CWE-502",
      "CWE-917"
    ],
    "exploited": true,
    "cvss": {
      "v31": {
        "score": 10,
        "severity": "critical",
        "vector": "CVSS:3.1/AV:N/AC:L/PR:N/UI:N/S:C/C:H/I:H/A:H",
        "source": "nvd",
        "exploitabilityScore": 3.9,
        "impactScore": 6
      },
      "v2": {
        "score": 9.3,
        "severity": "high",
        "vector": "AV:N/AC:M/Au:N/C:C/I:C/A:C",
        "source": "nvd",
        "exploitabilityScore": 8.6,
        "impactScore": 10
      }
    },
    "kev": {
      "name": "Apache Log4j2 Remote Code Execution Vulnerability",
      "dateAdded": "2021-12-10",
      "dueDate": "2021-12-24",
      "requiredAction": "For all affected software assets for which updates exist, the only acceptable remediation actions are: 1) Apply updates; OR 2) remove affected assets from agency networks. Temporary mitigations using one of the measures provided at https://www.cisa.gov/uscert/ed-22-02-apache-log4j-recommended-mitigation-measures are only acceptable until updates are available.",
      "knownRansomwareUse": true
    },
    "epss": {
      "score": 0.99999,
      "percentile": 1,
      "date": "2026-11-28"
    },
    "products": [
      {
        "vendor": "apache",
        "product": "log4j",
        "type": "application",
        "versions": [
          {
            "startIncluding": "2.0.1",
            "endExcluding": "2.3.1"
          },
          {
            "startIncluding": "2.4.0",
            "endExcluding": "2.12.2"
          },
          {
            "startIncluding": "2.13.0",
            "endExcluding": "2.15.0"
          },
          {
            "version": "2.0",
            "update": "beta9"
          }
        ]
      },
      {
        "vendor": "siemens",
        "product": "6bk1602-0aa12-0tp0_firmware",
        "type": "os",
        "versions": [
          {
            "endExcluding": "2.7.0"
          }
        ]
      }
    ],
    "productCount": 143,
    "affected": [
      {
        "vendor": "Apache Software Foundation",
        "product": "Apache Log4j2",
        "versions": [
          {
            "version": "2.0-beta9",
            "lessThan": "log4j-core*"
          }
        ]
      }
    ],
    "references": [
      {
        "url": "http://packetstormsecurity.com/files/165225/Apache-Log4j2-2.14.1-Remote-Code-Execution.html",
        "tags": [
          "Third Party Advisory",
          "VDB Entry"
        ]
      },
      {
        "url": "http://packetstormsecurity.com/files/165260/VMware-Security-Advisory-2021-0028.html",
        "tags": [
          "Third Party Advisory",
          "VDB Entry"
        ]
      },
      {
        "url": "http://packetstormsecurity.com/files/165261/Apache-Log4j2-2.14.1-Information-Disclosure.html",
        "tags": [
          "Exploit",
          "Third Party Advisory",
          "VDB Entry"
        ]
      }
    ],
    "referenceCount": 103,
    "assigner": "security@apache.org",
    "dataAsOf": {
      "nvd": "2026-11-28",
      "kev": "2026-11-27",
      "epss": "2026-11-28"
    }
  }
}
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## Updates

Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=npm&utm_medium=referral&utm_content=readme) and [Privacy Policy](https://apiverve.com/privacy?utm_source=npm&utm_medium=referral&utm_content=readme).

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

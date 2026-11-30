# [CVE Lookup API](https://apiverve.com/marketplace/cvelookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)

CVE Lookup returns a vulnerability by its CVE id: description, status, dates, severity, CVSS score, CWE weaknesses and whether it is known to be exploited (CISA KEV). Search by product or vendor, filtered by severity or year. Paid plans add every CVSS vector (4.0, 3.1, 3.0, 2.0), affected products with version ranges, references, KEV due dates and ransomware use, and the EPSS exploit probability. Data is refreshed weekly, so a CVE can be up to a week behind NVD.

The CVE Lookup API provides a simple, reliable way to integrate cve lookup functionality into your applications. Built for developers who need production-ready cve lookup capabilities without the complexity of building from scratch.

**[View API Details →](https://apiverve.com/marketplace/cvelookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![API Status](https://img.shields.io/badge/Status-Active-green.svg)](https://apiverve.com/marketplace/cvelookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
[![Method](https://img.shields.io/badge/Method-GET-blue.svg)](#)
[![Platform](https://img.shields.io/badge/Platform-Multi--Platform-orange.svg)](#installation)

**Available on:**
[![npm](https://img.shields.io/badge/npm-CB3837?style=flat&logo=npm&logoColor=white)](https://www.npmjs.com/package/@apiverve/cvelookup)
[![NuGet](https://img.shields.io/badge/NuGet-004880?style=flat&logo=nuget&logoColor=white)](https://www.nuget.org/packages/APIVerve.API.CVELookup)
[![PyPI](https://img.shields.io/badge/PyPI-3776AB?style=flat&logo=python&logoColor=white)](https://pypi.org/project/apiverve-cvelookup/)
[![RubyGems](https://img.shields.io/badge/RubyGems-E9573F?style=flat&logo=rubygems&logoColor=white)](https://rubygems.org/gems/apiverve_cvelookup)
[![Packagist](https://img.shields.io/badge/Packagist-F28D1A?style=flat&logo=packagist&logoColor=white)](https://packagist.org/packages/apiverve/cvelookup)
[![Go](https://img.shields.io/badge/Go-00ADD8?style=flat&logo=go&logoColor=white)](#-go)
[![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat&logo=dart&logoColor=white)](https://pub.dev/packages/apiverve_cvelookup)
[![JitPack](https://img.shields.io/badge/JitPack-2E7D32?style=flat&logo=android&logoColor=white)](#-android-jitpack)

---

## Quick Start

### Using JavaScript

```javascript
async function callCVELookupAPI() {
    try {
        const params = new URLSearchParams({
            cve: 'CVE-2021-44228',
            product: 'log4j',
            vendor: 'apache',
            severity: 'critical',
            year: 2024,
            limit: 10,
            page: 1
        });

        const response = await fetch(`https://api.apiverve.com/v1/cvelookup?${params}`, {
            method: 'GET',
            headers: {
                'x-api-key': 'YOUR_API_KEY_HERE'
            }
        });

        const data = await response.json();
        console.log(data);
    } catch (error) {
        console.error('Error:', error);
    }
}

callCVELookupAPI();
```

### Using cURL

```bash
curl -X GET "https://api.apiverve.com/v1/cvelookup?cve=CVE-2021-44228&product=log4j&vendor=apache&severity=critical&year=2024&limit=10&page=1" \
  -H "x-api-key: YOUR_API_KEY_HERE"
```

**Get your API key:** [https://apiverve.com](https://apiverve.com)

**📁 For more examples, see the [examples folder](./examples/)**

---

## Installation

Choose your preferred programming language:

### 📦 NPM (JavaScript/Node.js)

```bash
npm install @apiverve/cvelookup
```

[**View NPM Package →**](https://www.npmjs.com/package/@apiverve/cvelookup) | [**Package Code →**](./npm/)

---

### 🔷 NuGet (.NET/C#)

```bash
dotnet add package APIVerve.API.CVELookup
```

[**View NuGet Package →**](https://www.nuget.org/packages/APIVerve.API.CVELookup) | [**Package Code →**](./nuget/)

---

### 🐍 Python (PyPI)

```bash
pip install apiverve-cvelookup
```

[**View PyPI Package →**](https://pypi.org/project/apiverve-cvelookup/) | [**Package Code →**](./python/)

---

### 💎 Ruby (RubyGems)

```bash
gem install apiverve_cvelookup
```

[**View RubyGems Package →**](https://rubygems.org/gems/apiverve_cvelookup) | [**Package Code →**](./ruby/)

---

### 🐘 PHP (Packagist)

```bash
composer require apiverve/cvelookup
```

[**View Packagist Package →**](https://packagist.org/packages/apiverve/cvelookup) | [**Package Code →**](./php/)

---

### 🎯 Dart (pub.dev)

```bash
dart pub add apiverve_cvelookup
```

[**View pub.dev Package →**](https://pub.dev/packages/apiverve_cvelookup) | [**Package Code →**](./dart/)

---

### 🤖 Android (JitPack)

```gradle
implementation 'com.github.apiverve:cvelookup-api:1.0.0'
```

[**Package Code →**](./android/)

---

### 🐹 Go

```bash
go get github.com/apiverve/cvelookup-api/go
```

[**Package Code →**](./go/)

---

## Why Use This API?

| Feature | Benefit |
|---------|---------|
| **Multi-language SDKs** | Native packages for JavaScript, Python, C#, Go, and Android |
| **Simple Integration** | Single API key authentication, consistent response format |
| **Production Ready** | 99.9% uptime SLA, served from 24 global regions |
| **Comprehensive Docs** | Full examples, OpenAPI spec, and dedicated support |

---

## Documentation

- 🏠 **API Home:** [CVE Lookup API](https://apiverve.com/marketplace/cvelookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 📚 **API Reference:** [docs.apiverve.com/ref/cvelookup](https://docs.apiverve.com/ref/cvelookup)
- 📖 **OpenAPI Spec:** [openapi.yaml](./openapi.yaml)
- 💡 **Examples:** [examples/](./examples/)

---

## What Can You Build?

The CVE Lookup API is commonly used for:

- **Web Applications** - Add cve lookup features to your frontend or backend
- **Mobile Apps** - Native SDKs for Android development
- **Automation** - Integrate with n8n, Zapier, or custom workflows
- **SaaS Products** - Enhance your product with cve lookup capabilities
- **Data Pipelines** - Process and analyze data at scale

---

## API Reference

### Authentication
All requests require an API key in the header:
```
x-api-key: YOUR_API_KEY_HERE
```

Get your API key: [https://apiverve.com](https://apiverve.com)

### Response Format

Every APIVerve endpoint returns the same envelope — check `status`, then read `data`:

```json
{
  "status": "ok",
  "error": null,
  "data": { ... }
}
```

### Example Response

A real response from the CVE Lookup API:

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

## Support & Community

- 🏠 **API Home**: [CVE Lookup API](https://apiverve.com/marketplace/cvelookup?utm_source&#x3D;github&amp;utm_medium&#x3D;referral&amp;utm_content&#x3D;readme)
- 💬 **Support**: [https://apiverve.com/contact](https://apiverve.com/contact)
- 🐛 **Issues**: [GitHub Issues](../../issues)
- 📖 **Documentation**: [https://docs.apiverve.com](https://docs.apiverve.com)
- 🌐 **Website**: [https://apiverve.com](https://apiverve.com)

---

## Contributing

We welcome contributions! Please see [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

---

## Security

For security concerns, please review our [Security Policy](SECURITY.md).

---

## License

This project is licensed under the **MIT License** - see the [LICENSE](LICENSE) file for details.

---

## Acknowledgments

Built with ❤️ by [APIVerve](https://apiverve.com)

Copyright © 2026 APIVerve. All rights reserved.

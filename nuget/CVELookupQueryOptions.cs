using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.CVELookup
{
    /// <summary>
    /// Query options for the CVE Lookup API
    /// </summary>
    public class CVELookupQueryOptions
    {
        /// <summary>
        /// CVE id, for example CVE-2021-44228. Use cve to look up one CVE, or product and/or vendor to search
        /// </summary>
        [JsonProperty("cve")]
        public string Cve { get; set; }

        /// <summary>
        /// Product name to search, for example log4j or http_server
        /// </summary>
        [JsonProperty("product")]
        public string Product { get; set; }

        /// <summary>
        /// Vendor name to search or to narrow a product search, for example apache
        /// </summary>
        [JsonProperty("vendor")]
        public string Vendor { get; set; }

        /// <summary>
        /// Search filter: only CVEs with this headline severity
        /// </summary>
        [JsonProperty("severity")]
        public string Severity { get; set; }

        /// <summary>
        /// Search filter: only CVEs with this id year or published in this year
        /// </summary>
        [JsonProperty("year")]
        public int? Year { get; set; }

        /// <summary>
        /// Search filter: only CVEs in the CISA Known Exploited Vulnerabilities catalog
        /// </summary>
        [JsonProperty("exploited")]
        public bool? Exploited { get; set; }

        /// <summary>
        /// Search results per page, 1-25 (10 when omitted); free plans get up to 5
        /// </summary>
        [JsonProperty("limit")]
        public int? Limit { get; set; }

        /// <summary>
        /// Search page number, starting at 1
        /// </summary>
        [JsonProperty("page")]
        public int? Page { get; set; }
    }
}

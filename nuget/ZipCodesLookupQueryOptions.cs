using System;
using System.Collections.Generic;
using System.Text;
using Newtonsoft.Json;

namespace APIVerve.API.ZipCodesLookup
{
    /// <summary>
    /// Query options for the Zip Codes Lookup API
    /// </summary>
    public class ZipCodesLookupQueryOptions
    {
        /// <summary>
        /// The ZIP or postal code to look up. US: ZIP+4 (64082-1234) and ZIPs that lost their leading zero in a spreadsheet (2134 for 02134) are accepted. Elsewhere, spaces and hyphens are optional (SW1A 1AA or SW1A1AA); a full Canadian, Dutch or Irish code (M5V 3L9, 1012 JS, D02 X285) resolves to its published first part and is flagged approximate
        /// </summary>
        [JsonProperty("zip")]
        public string Zip { get; set; }

        /// <summary>
        /// Two-letter ISO country code for a postal code outside the US (GB, FR, DE, IN, JP...). Leave it out, or pass US, for the US ZIP lookup
        /// </summary>
        [JsonProperty("country")]
        public string Country { get; set; }

        /// <summary>
        /// A second ZIP or postal code in the same country; adds a distance object with the straight-line distance between the two centroids
        /// </summary>
        [JsonProperty("distanceTo")]
        public string DistanceTo { get; set; }
    }
}

/**
 * Basic Example - CVE Lookup API
 *
 * This example demonstrates how to use the CVE Lookup API.
 * Make sure to set your API key in the .env file or replace '[YOUR_API_KEY]' below.
 */

require('dotenv').config();
const cvelookupAPI = require('../index.js');

// Initialize the API client
const api = new cvelookupAPI({
    api_key: process.env.API_KEY || '[YOUR_API_KEY]'
});

// Example query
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

// Make the API request using callback
console.log('Making request to CVE Lookup API...\n');

api.execute(query, function (error, data) {
    if (error) {
        console.error('Error occurred:');
        if (error.error) {
            console.error('Message:', error.error);
            console.error('Status:', error.status);
        } else {
            console.error(JSON.stringify(error, null, 2));
        }
        return;
    }

    console.log('Response:');
    console.log(JSON.stringify(data, null, 2));
});

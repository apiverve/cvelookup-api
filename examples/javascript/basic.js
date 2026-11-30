/**
 * CVE Lookup API - Basic Usage Example
 *
 * This example demonstrates the basic usage of the CVE Lookup API.
 * API Documentation: https://docs.apiverve.com/ref/cvelookup
 */

const API_KEY = process.env.APIVERVE_API_KEY || 'YOUR_API_KEY_HERE';
const API_URL = 'https://api.apiverve.com/v1/cvelookup';

/**
 * Make a GET request to the CVE Lookup API
 */
async function callCVELookupAPI() {
  try {
    // Query parameters
    const params &#x3D; new URLSearchParams({
            cve: &#x27;CVE-2021-44228&#x27;,
            product: &#x27;log4j&#x27;,
            vendor: &#x27;apache&#x27;,
            severity: &#x27;critical&#x27;,
            year: 2024,
            limit: 10,
            page: 1
        });

    const response = await fetch(`${API_URL}?${params}`, {
      method: 'GET',
      headers: {
        'x-api-key': API_KEY
      }
    });

    // Check if response is successful
    if (!response.ok) {
      throw new Error(`HTTP error! status: ${response.status}`);
    }

    const data = await response.json();

    // Check API response status
    if (data.status === 'ok') {
      console.log('✓ Success!');
      console.log('Response data:', data.data);
      return data.data;
    } else {
      console.error('✗ API Error:', data.error || 'Unknown error');
      return null;
    }

  } catch (error) {
    console.error('✗ Request failed:', error.message);
    return null;
  }
}

// Run the example
callCVELookupAPI()
  .then(result => {
    if (result) {
      console.log('\n📊 Final Result:');
      console.log(JSON.stringify(result, null, 2));
    }
  });

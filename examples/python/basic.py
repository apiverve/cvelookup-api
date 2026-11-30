"""
CVE Lookup API - Basic Usage Example

This example demonstrates the basic usage of the CVE Lookup API.
API Documentation: https://docs.apiverve.com/ref/cvelookup
"""

import os
import requests
import json

API_KEY = os.getenv('APIVERVE_API_KEY', 'YOUR_API_KEY_HERE')
API_URL = 'https://api.apiverve.com/v1/cvelookup'

def call_cvelookup_api():
    """
    Make a GET request to the CVE Lookup API
    """
    try:
        # Query parameters
        params &#x3D; {&#x27;cve&#x27;: &#x27;CVE-2021-44228&#x27;, &#x27;product&#x27;: &#x27;log4j&#x27;, &#x27;vendor&#x27;: &#x27;apache&#x27;, &#x27;severity&#x27;: &#x27;critical&#x27;, &#x27;year&#x27;: 2024, &#x27;limit&#x27;: 10, &#x27;page&#x27;: 1}

        headers = {
            'x-api-key': API_KEY
        }

        response = requests.get(API_URL, headers=headers, params=params)

        # Raise exception for HTTP errors
        response.raise_for_status()

        data = response.json()

        # Check API response status
        if data.get('status') == 'ok':
            print('✓ Success!')
            print('Response data:', json.dumps(data['data'], indent=2))
            return data['data']
        else:
            print('✗ API Error:', data.get('error', 'Unknown error'))
            return None

    except requests.exceptions.RequestException as e:
        print(f'✗ Request failed: {e}')
        return None

if __name__ == '__main__':
    print('📤 Calling CVE Lookup API...\n')

    result = call_cvelookup_api()

    if result:
        print('\n📊 Final Result:')
        print(json.dumps(result, indent=2))
    else:
        print('\n✗ API call failed')

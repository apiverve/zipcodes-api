Zip Codes Lookup API
============

Zip Codes Lookup finds all postal codes within a city or resolves a code to its city and state, in the US by default and in about 120 more countries with the country parameter. Every US ZIP returns its primary county. Paid plans add the county and state FIPS codes, every county a ZIP crosses, the time zone, coordinates and the distance to a second code.


[![PyPI version](https://img.shields.io/pypi/v/apiverve-zipcodeslookup.svg)](https://pypi.org/project/apiverve-zipcodeslookup/)

This is a Python wrapper for the [Zip Codes Lookup API](https://apiverve.com/marketplace/zipcodes?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Installation

Using `pip`:

```bash
pip install apiverve-zipcodeslookup
```

Using `pip3`:

```bash
pip3 install apiverve-zipcodeslookup
```

---

## Configuration

Before using the Zip Codes Lookup API client, you have to setup your account and obtain your API Key.
You can get it by signing up at [https://apiverve.com](https://apiverve.com?utm_source=pypi&utm_medium=referral&utm_content=readme)

---

## Quick Start

Here's a simple example to get you started quickly:

```python
from apiverve_zipcodeslookup.apiClient import ZipcodesAPIClient

# Initialize the client with your APIVerve API key
api = ZipcodesAPIClient("[YOUR_API_KEY]")

query = {
    "zip": "64082",
    "country": "GB",
    "distanceTo": "64106"
}

try:
    # Make the API call
    result = api.execute(query)

    # Print the result
    print(result)
except Exception as e:
    print(f"Error: {e}")
```

---

## Usage

The Zip Codes Lookup API documentation is found here: [https://docs.apiverve.com/ref/zipcodes](https://docs.apiverve.com/ref/zipcodes?utm_source=pypi&utm_medium=referral&utm_content=readme).
You can find parameters, example responses, and status codes documented here.

### Setup

```python
# Import the client module
from apiverve_zipcodeslookup.apiClient import ZipcodesAPIClient

# Initialize the client with your APIVerve API key
api = ZipcodesAPIClient("[YOUR_API_KEY]")
```

---

## Perform Request

Using the API client, you can perform requests to the API.

###### Define Query

```python
query = {
    "zip": "64082",
    "country": "GB",
    "distanceTo": "64106"
}
```

###### Simple Request

```python
# Make a request to the API
result = api.execute(query)

# Print the result
print(result)
```

###### Example Response

```json
{
  "status": "ok",
  "error": null,
  "data": {
    "zipcode": "64082",
    "state_abbr": "MO",
    "latitude": "38.850243",
    "longitude": "-94.39570",
    "city": "Lees Summit",
    "state": "Missouri",
    "timezone": "America/Chicago",
    "county": "Jackson County",
    "countyFips": "29095",
    "stateFips": "29",
    "counties": [
      {
        "name": "Jackson County",
        "fips": "29095",
        "landShare": 0.9077
      },
      {
        "name": "Cass County",
        "fips": "29037",
        "landShare": 0.0923
      }
    ],
    "zipType": "standard",
    "distance": {
      "zipcode": "64106",
      "city": "Kansas City",
      "state_abbr": "MO",
      "miles": 19.94,
      "kilometers": 32.09
    }
  }
}
```

---

## Error Handling

The API client provides comprehensive error handling through the `ZipcodesAPIClientError` exception. Here are some examples:

### Basic Error Handling

```python
from apiverve_zipcodeslookup.apiClient import ZipcodesAPIClient, ZipcodesAPIClientError

api = ZipcodesAPIClient("[YOUR_API_KEY]")

query = {
    "zip": "64082",
    "country": "GB",
    "distanceTo": "64106"
}

try:
    result = api.execute(query)
    print("Success!")
    print(result)
except ZipcodesAPIClientError as e:
    print(f"API Error: {e.message}")
    if e.status_code:
        print(f"Status Code: {e.status_code}")
    if e.response:
        print(f"Response: {e.response}")
```

### Handling Specific Error Types

```python
from apiverve_zipcodeslookup.apiClient import ZipcodesAPIClient, ZipcodesAPIClientError

api = ZipcodesAPIClient("[YOUR_API_KEY]")

query = {
    "zip": "64082",
    "country": "GB",
    "distanceTo": "64106"
}

try:
    result = api.execute(query)

    # Check for successful response
    if result.get('status') == 'success':
        print("Request successful!")
        print(result.get('data'))
    else:
        print(f"API returned an error: {result.get('error')}")

except ZipcodesAPIClientError as e:
    # Handle API client errors
    if e.status_code == 401:
        print("Unauthorized: Invalid API key")
    elif e.status_code == 429:
        print("Rate limit exceeded")
    elif e.status_code >= 500:
        print("Server error - please try again later")
    else:
        print(f"API error: {e.message}")
except Exception as e:
    # Handle unexpected errors
    print(f"Unexpected error: {str(e)}")
```

### Using Context Manager (Recommended)

The client supports the context manager protocol for automatic resource cleanup:

```python
from apiverve_zipcodeslookup.apiClient import ZipcodesAPIClient, ZipcodesAPIClientError

query = {
    "zip": "64082",
    "country": "GB",
    "distanceTo": "64106"
}

# Using context manager ensures proper cleanup
with ZipcodesAPIClient("[YOUR_API_KEY]") as api:
    try:
        result = api.execute(query)
        print(result)
    except ZipcodesAPIClientError as e:
        print(f"Error: {e.message}")
# Session is automatically closed here
```

---

## Advanced Features

### Debug Mode

Enable debug logging to see detailed request and response information:

```python
from apiverve_zipcodeslookup.apiClient import ZipcodesAPIClient

# Enable debug mode
api = ZipcodesAPIClient("[YOUR_API_KEY]", debug=True)

query = {
    "zip": "64082",
    "country": "GB",
    "distanceTo": "64106"
}

# Debug information will be printed to console
result = api.execute(query)
```

### Manual Session Management

If you need to manually manage the session lifecycle:

```python
from apiverve_zipcodeslookup.apiClient import ZipcodesAPIClient

api = ZipcodesAPIClient("[YOUR_API_KEY]")

query = {
    "zip": "64082",
    "country": "GB",
    "distanceTo": "64106"
}

try:
    result = api.execute(query)
    print(result)
finally:
    # Manually close the session when done
    api.close()
```

---

## Customer Support

Need any assistance? [Get in touch with Customer Support](https://apiverve.com/contact?utm_source=pypi&utm_medium=referral&utm_content=readme).

---

## Updates
Stay up to date by following [@apiverveHQ](https://twitter.com/apiverveHQ) on Twitter.

---

## Legal

All usage of the APIVerve website, API, and services is subject to the [APIVerve Terms of Service](https://apiverve.com/terms?utm_source=pypi&utm_medium=referral&utm_content=readme) and all legal documents and agreements.

---

## License
Licensed under the MIT License (MIT)

Copyright (&copy;) 2026 APIVerve, and EvlarSoft LLC

Permission is hereby granted, free of charge, to any person obtaining a copy of this software and associated documentation files (the "Software"), to deal in the Software without restriction, including without limitation the rights to use, copy, modify, merge, publish, distribute, sublicense, and/or sell copies of the Software, and to permit persons to whom the Software is furnished to do so, subject to the following conditions:

The above copyright notice and this permission notice shall be included in all copies or substantial portions of the Software.

THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY, FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM, OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE SOFTWARE.

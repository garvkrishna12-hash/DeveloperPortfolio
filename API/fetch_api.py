import urllib.request
import json

HOST = "://github.com"
ENDPOINT = "users"
USERNAME = "octocat"
API_URL = "https://" + HOST + "/" + ENDPOINT + "/" + USERNAME
OUTPUT_FILE = "api_response.json"

def fetch_github_profile():
    print("Connecting to " + API_URL + "...")
    request = urllib.request.Request(
        API_URL,
        headers={"User-Agent": "DeveloperPortfolio-Student-App"}
    )
    try:
        with urllib.request.urlopen(request) as response:
            status_code = response.getcode()
            raw_data = response.read().decode("utf-8")
            parsed_json = json.loads(raw_data)
            with open(OUTPUT_FILE, "w", encoding="utf-8") as json_file:
                json.dump(parsed_json, json_file, indent=4)
            print("Success! HTTP Status Code:", status_code)
            print("User Name   :", parsed_json.get("name"))
            print("Public Repos:", parsed_json.get("public_repos"))
            print("Full JSON saved to", OUTPUT_FILE)
    except Exception as error:
        print("Failed to fetch API data:", error)

if __name__ == "__main__":
    fetch_github_profile()

import requests

URL = "https://YOUR-PROJECT.supabase.co"
KEY = "YOUR-PUBLISHABLE-KEY"

r = requests.get(f"{URL}/rest/v1/tickets", headers={"apikey": KEY})
print(r.status_code, r.json())

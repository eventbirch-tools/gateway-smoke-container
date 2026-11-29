import json, os, urllib.request
key = os.environ.get("GATEWAY_API_KEY", "")
print("configured" if key else "no key")

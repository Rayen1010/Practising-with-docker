import os
import requests

name = os.getenv("NAME", "World")
print(f"Hello, {name}!")
print(f"Requests version: {requests.__version__}")
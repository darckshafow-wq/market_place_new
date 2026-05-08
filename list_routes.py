
import sys
import os

# Add the backend directory to sys.path
sys.path.append('/home/darck/projet/backend_market_piece')

try:
    from main import app
    print("Routes found:")
    for route in app.routes:
        methods = getattr(route, 'methods', None)
        path = getattr(route, 'path', None)
        print(f"{methods} {path}")
except Exception as e:
    print(f"Error: {e}")

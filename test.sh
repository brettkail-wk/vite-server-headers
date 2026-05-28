#!/bin/bash
set -e

npx vite > /dev/null &
VITE_PID=$!
trap "kill $VITE_PID 2>/dev/null" EXIT

url=http://localhost:5173

# Wait for server to be ready
until curl -s -o /dev/null $url; do
  sleep 0.2
done

echo "=== GET request headers ==="
curl -s -D - -o /dev/null "$url"

echo "=== POST request headers ==="
curl -s -D - -o /dev/null -X POST "$url"

#!/bin/bash

echo "Running tests..."

# Run from repo root in CI. Verify the app HTML exists at the expected path.
if [ -f ".github/workflow/app/index.html" ]; then
  echo "Test passed: index.html exists"
  exit 0
else
  echo "Test failed: index.html not found at .github/workflow/app/index.html"
  exit 1
fi

#!/bin/bash

# Install dependencies
npm install

# Build the project
npm run build

# Create a _redirects file for SPA routing
echo "/* /index.html 200" > dist/_redirects

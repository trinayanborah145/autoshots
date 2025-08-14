# Deployment Guide

This guide will help you deploy the website to GitHub Pages.

## Prerequisites

- Node.js (v16 or later)
- npm (comes with Node.js)
- Git
- GitHub account

## Deployment Steps

1. **Update Configuration**
   - In `vite.config.ts`, update the `base` URL to match your GitHub repository name:
     ```typescript
     base: isProduction ? '/your-repo-name/' : '/',
     ```
   - In `package.json`, update the `homepage` field:
     ```json
     "homepage": "https://your-github-username.github.io/your-repo-name"
     ```

2. **Create a GitHub Repository**
   - Create a new repository on GitHub
   - Don't initialize it with README, .gitignore, or license

3. **Initialize Git and Push to GitHub**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin https://github.com/your-username/your-repo-name.git
   git push -u origin main
   ```

4. **Deploy to GitHub Pages**
   ```bash
   npm run deploy
   ```

5. **Enable GitHub Pages**
   - Go to your repository on GitHub
   - Click on "Settings"
   - Go to "Pages" in the left sidebar
   - Under "Source", select "gh-pages" branch and "/ (root)" folder
   - Click "Save"

6. **Access Your Deployed Site**
   - Your site will be available at: `https://your-username.github.io/your-repo-name`
   - It might take a few minutes for the site to be available after deployment

## Updating the Deployed Site

1. Make your changes to the code
2. Commit and push the changes to the main branch
3. Run `npm run deploy` again to update the deployment

## Local Development

To run the site locally:

```bash
npm install
npm run dev
```

Then open `http://localhost:5173` in your browser.

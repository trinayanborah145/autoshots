# Netlify Deployment Guide

Follow these steps to deploy your website to Netlify:

## Method 1: Netlify CLI (Recommended)

1. **Install Netlify CLI** (if you haven't already):
   ```bash
   npm install -g netlify-cli
   ```

2. **Build your project locally**:
   ```bash
   npm install
   npm run build
   ```

3. **Deploy to Netlify**:
   ```bash
   netlify deploy
   ```
   - If this is your first time, log in to your Netlify account
   - Choose "Create & configure a new site"
   - Select your team (or create one)
   - Give your site a name or press Enter for a random name
   - Set the publish directory to `dist`

4. **Deploy to production**:
   ```bash
   netlify deploy --prod
   ```

## Method 2: Connect to GitHub

1. **Push your code to GitHub** (if you haven't already):
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git branch -M main
   git remote add origin YOUR_GITHUB_REPO_URL
   git push -u origin main
   ```

2. **Deploy to Netlify**:
   - Go to [Netlify](https://www.netlify.com/) and sign up/log in
   - Click on "Add new site" > "Import an existing project"
   - Choose "GitHub" as your Git provider
   - Select your repository
   - Configure the build settings:
     - Build command: `npm run build`
     - Publish directory: `dist`
   - Click "Deploy site"

## Environment Variables (if needed)

If you add environment variables in the future:

1. In the Netlify dashboard, go to "Site settings" > "Build & deploy" > "Environment"
2. Add your environment variables
3. Trigger a new deploy

## Custom Domain (Optional)

1. In the Netlify dashboard, go to "Domain management"
2. Click "Add custom domain"
3. Follow the instructions to set up your domain

## Continuous Deployment

Netlify will automatically deploy new changes when you push to your connected Git repository.

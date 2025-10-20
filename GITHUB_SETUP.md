# GitHub Setup Guide

Follow these steps to upload this Flutter boilerplate to GitHub.

## 📋 Prerequisites

- GitHub account
- Git installed on your computer
- This Flutter boilerplate project

## 🚀 Steps to Upload to GitHub

### 1. Create a New Repository on GitHub

1. Go to [GitHub](https://github.com)
2. Click the **"+"** icon in the top right
3. Select **"New repository"**
4. Fill in the details:
   - **Repository name**: `flutter_boilerplate` (or your preferred name)
   - **Description**: "A production-ready Flutter boilerplate with Clean Architecture, BLoC/Cubit, Dio, and GoRouter"
   - **Visibility**: Public or Private
   - **DO NOT** initialize with README, .gitignore, or license (we already have these)
5. Click **"Create repository"**

### 2. Connect Local Repository to GitHub

After creating the repository, GitHub will show you commands. Use these:

```bash
# Add the remote repository
git remote add origin https://github.com/YOUR_USERNAME/flutter_boilerplate.git

# Rename the branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main
```

Replace `YOUR_USERNAME` with your actual GitHub username.

### 3. Verify Upload

1. Refresh your GitHub repository page
2. You should see all your files uploaded
3. The README.md should be displayed on the main page

## 🎨 Customize Your Repository

### Update Repository Information

1. Go to your repository settings
2. Add topics/tags:
   - `flutter`
   - `clean-architecture`
   - `bloc`
   - `cubit`
   - `dio`
   - `go-router`
   - `boilerplate`
   - `flutter-template`

### Add Repository Banner (Optional)

Create a banner image and add it to the README:

```markdown
![Flutter Boilerplate](assets/banner.png)
```

### Enable GitHub Pages (Optional)

If you want to host documentation:
1. Go to Settings → Pages
2. Select source branch (main)
3. Select folder (/docs)

## 📝 Update README

Before pushing, update the README.md with your repository URL:

```bash
# Find and replace in README.md
# From: https://github.com/yourusername/flutter_boilerplate.git
# To: https://github.com/YOUR_ACTUAL_USERNAME/flutter_boilerplate.git
```

## 🔒 .gitignore Verification

Verify that sensitive files are ignored:

```bash
# Check what will be committed
git status

# Should NOT see:
# - .env files with secrets
# - build/ folder
# - .dart_tool/
# - IDE specific files
```

## 📦 Create a Release (Optional)

After initial upload:

1. Go to **Releases** → **Create a new release**
2. Tag: `v1.0.0`
3. Title: `Initial Release - Flutter Clean Architecture Boilerplate`
4. Description:
```markdown
## 🎉 Initial Release

A production-ready Flutter boilerplate with:
- ✅ Clean Architecture
- ✅ BLoC/Cubit State Management
- ✅ Dio HTTP Client
- ✅ GoRouter Navigation
- ✅ Dependency Injection
- ✅ Example Feature

### What's Included
- Complete Clean Architecture implementation
- Example Posts feature
- API service layer with Dio
- GoRouter setup
- Comprehensive documentation

### Getting Started
See [Quick Start Guide](QUICK_START.md)
```

## 🎯 Setting Up Branch Protection (Recommended)

For collaborative projects:

1. Go to Settings → Branches
2. Add rule for `main` branch:
   - ✅ Require pull request reviews
   - ✅ Require status checks to pass
   - ✅ Require branches to be up to date

## 📢 Share Your Repository

### Add Badges to README

Add status badges at the top of README.md:

```markdown
[![Flutter](https://img.shields.io/badge/Flutter-3.5+-blue.svg)](https://flutter.dev/)
[![Dart](https://img.shields.io/badge/Dart-3.5+-blue.svg)](https://dart.dev/)
[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Stars](https://img.shields.io/github/stars/YOUR_USERNAME/flutter_boilerplate)](https://github.com/YOUR_USERNAME/flutter_boilerplate/stargazers)
```

### Social Media

Share your boilerplate on:
- Twitter/X with hashtags: #FlutterDev #CleanArchitecture #BLoC
- Reddit: r/FlutterDev
- Dev.to
- LinkedIn

## 🔄 Keeping It Updated

### Regular Updates

```bash
# Make changes
git add .
git commit -m "Update: description of changes"
git push origin main
```

### Creating Feature Branches

```bash
# Create new branch
git checkout -b feature/new-feature

# Make changes and commit
git add .
git commit -m "Add: new feature"

# Push branch
git push origin feature/new-feature

# Create Pull Request on GitHub
```

## 📊 GitHub Actions (Optional)

Create `.github/workflows/flutter.yml`:

```yaml
name: Flutter CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  build:
    runs-on: ubuntu-latest

    steps:
    - uses: actions/checkout@v3
    
    - uses: subosito/flutter-action@v2
      with:
        flutter-version: '3.5.0'
    
    - name: Install dependencies
      run: flutter pub get
    
    - name: Analyze project
      run: flutter analyze
    
    - name: Run tests
      run: flutter test
```

## 🎓 Make It a Template

Allow others to use your boilerplate as a template:

1. Go to Settings
2. Check ✅ "Template repository"
3. Users can now click "Use this template" to create their own copy

## 📝 Contributing Guide

Make it easy for others to contribute:

1. Create `CONTRIBUTING.md` ✅ (Already created)
2. Create issue templates:
   - `.github/ISSUE_TEMPLATE/bug_report.md`
   - `.github/ISSUE_TEMPLATE/feature_request.md`
3. Create pull request template:
   - `.github/PULL_REQUEST_TEMPLATE.md`

## 🌟 Get Stars

Encourage users to star your repository:
- Add "If you find this useful, please ⭐ star the repo!" to README
- Share on social media
- Write blog posts about it
- Create video tutorials

## 📈 Analytics

Track your repository:
- Enable GitHub Insights
- Monitor stars, forks, and clones
- Check which files are most viewed
- See contributor activity

## 🎉 You're Done!

Your Flutter boilerplate is now on GitHub and ready for the world to use!

### Quick Verification Checklist

- [ ] Repository created on GitHub
- [ ] Code pushed to GitHub
- [ ] README displays correctly
- [ ] All files are present
- [ ] .gitignore working properly
- [ ] Documentation is accessible
- [ ] License file is present
- [ ] Repository topics/tags added
- [ ] Repository description added
- [ ] (Optional) Made it a template repository
- [ ] (Optional) Added badges
- [ ] (Optional) Created first release

### Share Your Work

```
🎊 Congratulations! Your Flutter boilerplate is now public!

Share it:
📱 Repository URL: https://github.com/YOUR_USERNAME/flutter_boilerplate
📖 Docs: https://github.com/YOUR_USERNAME/flutter_boilerplate#readme
```

---

**Need help?** Open an issue or check [GitHub Docs](https://docs.github.com)


# 🚀 GitHub Setup Guide

This guide will help you push your AgroFarm project to GitHub.

## Prerequisites

- Git installed on your Mac
- GitHub account created
- Terminal/Command Line access

## Step-by-Step Instructions

### 1. Install Git (if not already installed)

```bash
# Check if git is installed
git --version

# If not installed, install via Homebrew
brew install git
```

### 2. Configure Git

```bash
# Set your name
git config --global user.name "Your Name"

# Set your email (use your GitHub email)
git config --global user.email "your.email@example.com"

# Verify configuration
git config --list
```

### 3. Prepare Your Project

```bash
# Navigate to your project directory
cd /path/to/AGRO-TECH

# Check current status
ls -la

# Make sure config.py is not tracked (it contains API keys)
# The .gitignore file already handles this
```

### 4. Initialize Git Repository

```bash
# Initialize git in your project
git init

# Check status
git status
```

### 5. Stage Your Files

```bash
# Add all files (respecting .gitignore)
git add .

# Or add specific files
git add app.py
git add templates/
git add static/
git add utils/
git add requirements.txt
git add README_NEW.md

# Check what will be committed
git status
```

### 6. Create Initial Commit

```bash
# Commit with a message
git commit -m "Initial commit: AgroFarm - Smart Agricultural Assistant

- Flask web application with 3 modules
- Crop recommendation system
- Disease detection system
- Fertilizer recommendation system
- Responsive UI with glass-morphism design
- Complete documentation"

# Verify commit
git log
```

### 7. Create GitHub Repository

**Option A: Via GitHub Website**

1. Go to https://github.com
2. Click the "+" icon → "New repository"
3. Repository name: `agro-farm` or `smart-agriculture-assistant`
4. Description: "AI-powered agricultural assistant using Vision Transformers and Ensemble Learning"
5. Choose: Public (for portfolio) or Private
6. **DO NOT** initialize with README (we already have one)
7. Click "Create repository"

**Option B: Via GitHub CLI**

```bash
# Install GitHub CLI (if not installed)
brew install gh

# Login to GitHub
gh auth login

# Create repository
gh repo create agro-farm --public --source=. --remote=origin
```

### 8. Connect Local Repository to GitHub

```bash
# Add remote origin (replace with your username)
git remote add origin https://github.com/YOUR_USERNAME/agro-farm.git

# Verify remote
git remote -v
```

### 9. Push to GitHub

```bash
# Rename branch to main (if needed)
git branch -M main

# Push to GitHub
git push -u origin main

# Enter your GitHub credentials if prompted
```

### 10. Verify on GitHub

1. Go to https://github.com/YOUR_USERNAME/agro-farm
2. You should see all your files
3. README should be displayed on the homepage

## 🔒 Important: Protect Your API Keys

### Before Pushing, Ensure:

```bash
# Check that config.py is NOT being tracked
git status

# If config.py appears, remove it
git rm --cached config.py

# Add to .gitignore (already done)
echo "config.py" >> .gitignore

# Commit the change
git add .gitignore
git commit -m "Ensure config.py is ignored"
git push
```

### Create config.example.py Instead

```bash
# Copy config.py to config.example.py (already created)
cp config.py config.example.py

# Edit config.example.py and replace real API key with placeholder
# Then add and commit
git add config.example.py
git commit -m "Add config example file"
git push
```

## 📝 Update README

```bash
# Rename README_NEW.md to README.md
mv README_NEW.md README.md

# Remove old README if exists
rm -f README.old.md

# Commit
git add README.md
git commit -m "Update README with comprehensive documentation"
git push
```

## 🏷️ Add Topics/Tags on GitHub

1. Go to your repository on GitHub
2. Click "About" (gear icon)
3. Add topics:
   - `machine-learning`
   - `deep-learning`
   - `agriculture`
   - `vision-transformer`
   - `flask`
   - `python`
   - `ensemble-learning`
   - `final-year-project`
   - `ai`
   - `computer-vision`

## 📊 Add GitHub Actions (Optional)

Create `.github/workflows/python-app.yml`:

```yaml
name: Python Application

on: [push, pull_request]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
    - uses: actions/checkout@v2
    - name: Set up Python
      uses: actions/setup-python@v2
      with:
        python-version: 3.8
    - name: Install dependencies
      run: |
        python -m pip install --upgrade pip
        pip install -r requirements.txt
    - name: Lint with flake8
      run: |
        pip install flake8
        flake8 . --count --select=E9,F63,F7,F82 --show-source --statistics
```

## 🎨 Add Repository Badges

Add to top of README.md:

```markdown
[![Python](https://img.shields.io/badge/Python-3.8+-blue.svg)](https://www.python.org/downloads/)
[![Flask](https://img.shields.io/badge/Flask-2.0+-green.svg)](https://flask.palletsprojects.com/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![GitHub stars](https://img.shields.io/github/stars/YOUR_USERNAME/agro-farm.svg)](https://github.com/YOUR_USERNAME/agro-farm/stargazers)
```

## 🔄 Regular Updates

```bash
# After making changes
git add .
git commit -m "Description of changes"
git push

# Or use shortcuts
git commit -am "Quick update"
git push
```

## 🌿 Branching Strategy

```bash
# Create a new branch for features
git checkout -b feature/new-model

# Make changes, commit
git add .
git commit -m "Add new model"

# Push branch
git push -u origin feature/new-model

# Create Pull Request on GitHub
# After merge, switch back to main
git checkout main
git pull
```

## 📦 Large Files (Models)

Since model files are too large for GitHub:

### Option 1: Git LFS (Large File Storage)

```bash
# Install Git LFS
brew install git-lfs
git lfs install

# Track large files
git lfs track "*.pkl"
git lfs track "*.pth"
git lfs track "*.h5"

# Add .gitattributes
git add .gitattributes
git commit -m "Add Git LFS tracking"
git push
```

### Option 2: External Storage (Recommended)

1. Upload models to Google Drive/Dropbox
2. Add download link to README
3. Create a script to download models:

```bash
# download_models.sh
#!/bin/bash
echo "Downloading models..."
# Add your download commands here
```

## ✅ Final Checklist

- [ ] .gitignore is properly configured
- [ ] config.py is NOT tracked (API keys protected)
- [ ] README.md is comprehensive
- [ ] LICENSE file is added
- [ ] All code is committed
- [ ] Repository is pushed to GitHub
- [ ] Topics/tags are added
- [ ] Repository description is set
- [ ] Model download instructions are clear

## 🎉 You're Done!

Your project is now on GitHub! Share the link:
```
https://github.com/YOUR_USERNAME/agro-farm
```

## 📱 Next Steps

1. Add project to your LinkedIn
2. Share on Twitter/social media
3. Add to your portfolio website
4. Consider writing a blog post about it
5. Submit to project showcases

## 🆘 Troubleshooting

### Issue: "Permission denied (publickey)"

```bash
# Generate SSH key
ssh-keygen -t ed25519 -C "your.email@example.com"

# Add to ssh-agent
eval "$(ssh-agent -s)"
ssh-add ~/.ssh/id_ed25519

# Copy public key
cat ~/.ssh/id_ed25519.pub

# Add to GitHub: Settings → SSH Keys → New SSH Key
```

### Issue: "Large files detected"

```bash
# Use Git LFS or remove large files
git rm --cached models/*.pkl
git commit -m "Remove large model files"
git push
```

### Issue: "Merge conflicts"

```bash
# Pull latest changes
git pull origin main

# Resolve conflicts in files
# Then commit
git add .
git commit -m "Resolve merge conflicts"
git push
```

---

Need help? Open an issue on GitHub or contact the maintainer!

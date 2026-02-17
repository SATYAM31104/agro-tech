# ⚡ Quick Start Guide

## 🚀 Push to GitHub in 5 Minutes

### Option 1: Automated Script (Easiest)

```bash
# Navigate to project directory
cd AGRO-TECH

# Run the setup script
./setup_github.sh
```

The script will:
- ✅ Initialize git repository
- ✅ Stage all files
- ✅ Create initial commit
- ✅ Set up remote
- ✅ Guide you through pushing

### Option 2: Manual Steps

```bash
# 1. Initialize git
git init

# 2. Add files
git add .

# 3. Commit
git commit -m "Initial commit: AgroFarm project"

# 4. Create repo on GitHub (via website)
# Go to: https://github.com/new

# 5. Add remote (replace YOUR_USERNAME)
git remote add origin https://github.com/YOUR_USERNAME/agro-farm.git

# 6. Push
git branch -M main
git push -u origin main
```

## 🔐 Important: Before Pushing

### Protect Your API Keys

```bash
# Make sure config.py is NOT tracked
git status | grep config.py

# If it appears, remove it
git rm --cached config.py

# Verify .gitignore includes config.py
cat .gitignore | grep config.py
```

### Use config.example.py

```bash
# Copy your config
cp config.py config.example.py

# Edit config.example.py and replace API key with placeholder
# Example: weather_api_key = "YOUR_API_KEY_HERE"

# Add to git
git add config.example.py
git commit -m "Add config example"
```

## 📝 Update README

```bash
# Use the new comprehensive README
mv README_NEW.md README.md

# Commit
git add README.md
git commit -m "Update README"
git push
```

## 🎨 Make Your Repo Look Professional

### 1. Add Repository Description
On GitHub → Settings → Description:
```
AI-powered agricultural assistant using Vision Transformers and Ensemble Learning for crop recommendation, disease detection, and fertilizer suggestions.
```

### 2. Add Topics
Click "About" → Add topics:
- machine-learning
- deep-learning
- agriculture
- vision-transformer
- flask
- python
- ensemble-learning
- final-year-project

### 3. Add Website (if deployed)
```
https://your-app.herokuapp.com
```

### 4. Enable Issues & Discussions
Settings → Features → Check:
- ✅ Issues
- ✅ Discussions (optional)

## 📊 Add Badges to README

Add at the top of README.md:

```markdown
[![Python](https://img.shields.io/badge/Python-3.8+-blue.svg)](https://www.python.org/)
[![Flask](https://img.shields.io/badge/Flask-2.0+-green.svg)](https://flask.palletsprojects.com/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)
[![Stars](https://img.shields.io/github/stars/YOUR_USERNAME/agro-farm.svg)](https://github.com/YOUR_USERNAME/agro-farm/stargazers)
```

## 🔄 Regular Updates

```bash
# After making changes
git add .
git commit -m "Description of changes"
git push
```

## 🆘 Common Issues

### "Permission denied (publickey)"
```bash
# Use HTTPS instead of SSH
git remote set-url origin https://github.com/YOUR_USERNAME/agro-farm.git
```

### "Authentication failed"
```bash
# Use Personal Access Token instead of password
# Generate at: https://github.com/settings/tokens
# Use token as password when prompted
```

### "Repository not found"
```bash
# Make sure you created the repo on GitHub first
# Go to: https://github.com/new
```

## ✅ Checklist

Before pushing:
- [ ] config.py is in .gitignore
- [ ] No API keys in tracked files
- [ ] README.md is updated
- [ ] LICENSE file exists
- [ ] .gitignore is configured
- [ ] All code is tested locally

After pushing:
- [ ] Repository description added
- [ ] Topics/tags added
- [ ] README displays correctly
- [ ] All files are visible
- [ ] No sensitive data exposed

## 🎉 Success!

Your project is now on GitHub! 

Share it:
- 📱 LinkedIn
- 🐦 Twitter
- 💼 Portfolio
- 📧 Email to professors/recruiters

## 📚 Next Steps

1. **Deploy the app** (Heroku/AWS/GCP)
2. **Add CI/CD** (GitHub Actions)
3. **Write blog post** about your project
4. **Create demo video**
5. **Submit to showcases** (Devpost, etc.)

---

Need help? Check GITHUB_SETUP.md for detailed instructions!

#!/bin/bash

# AgroFarm GitHub Setup Script
# This script helps you push your project to GitHub

echo "🌾 AgroFarm - GitHub Setup Script"
echo "=================================="
echo ""

# Check if git is installed
if ! command -v git &> /dev/null; then
    echo "❌ Git is not installed. Please install it first:"
    echo "   brew install git"
    exit 1
fi

echo "✅ Git is installed"
echo ""

# Check if already a git repository
if [ -d .git ]; then
    echo "⚠️  This is already a git repository"
    echo "   Current remote:"
    git remote -v
    echo ""
    read -p "Do you want to continue? (y/n) " -n 1 -r
    echo ""
    if [[ ! $REPLY =~ ^[Yy]$ ]]; then
        exit 1
    fi
else
    echo "📦 Initializing git repository..."
    git init
    echo "✅ Git repository initialized"
    echo ""
fi

# Check if config.py exists and warn about API keys
if [ -f config.py ]; then
    echo "⚠️  WARNING: config.py contains API keys!"
    echo "   Make sure it's in .gitignore (already configured)"
    echo ""
fi

# Rename README if needed
if [ -f README_NEW.md ] && [ ! -f README.md ]; then
    echo "📝 Renaming README_NEW.md to README.md..."
    mv README_NEW.md README.md
    echo "✅ README renamed"
    echo ""
fi

# Show what will be committed
echo "📋 Files to be committed:"
git status --short
echo ""

read -p "Do you want to stage all files? (y/n) " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    git add .
    echo "✅ Files staged"
    echo ""
fi

# Create initial commit
echo "💬 Creating initial commit..."
git commit -m "Initial commit: AgroFarm - Smart Agricultural Assistant

- Flask web application with 3 modules
- Crop recommendation using ensemble learning
- Disease detection using Vision Transformer
- Fertilizer recommendation system
- Responsive UI with modern design
- Complete documentation and setup guides"

echo "✅ Initial commit created"
echo ""

# Get GitHub username
read -p "Enter your GitHub username: " github_username
echo ""

# Get repository name
read -p "Enter repository name (default: agro-farm): " repo_name
repo_name=${repo_name:-agro-farm}
echo ""

# Check if remote already exists
if git remote | grep -q "origin"; then
    echo "⚠️  Remote 'origin' already exists"
    git remote -v
    echo ""
    read -p "Do you want to update it? (y/n) " -n 1 -r
    echo ""
    if [[ $REPLY =~ ^[Yy]$ ]]; then
        git remote remove origin
        git remote add origin "https://github.com/$github_username/$repo_name.git"
        echo "✅ Remote updated"
    fi
else
    git remote add origin "https://github.com/$github_username/$repo_name.git"
    echo "✅ Remote added"
fi
echo ""

# Rename branch to main
current_branch=$(git branch --show-current)
if [ "$current_branch" != "main" ]; then
    echo "🔄 Renaming branch to 'main'..."
    git branch -M main
    echo "✅ Branch renamed"
    echo ""
fi

# Show next steps
echo "🎉 Setup complete!"
echo ""
echo "📝 Next steps:"
echo "   1. Create repository on GitHub:"
echo "      https://github.com/new"
echo "      Repository name: $repo_name"
echo "      Description: AI-powered agricultural assistant"
echo "      Public/Private: Your choice"
echo "      DO NOT initialize with README"
echo ""
echo "   2. Push to GitHub:"
echo "      git push -u origin main"
echo ""
echo "   3. If you get authentication errors:"
echo "      - Use Personal Access Token instead of password"
echo "      - Or set up SSH keys (see GITHUB_SETUP.md)"
echo ""
echo "📚 For detailed instructions, see: GITHUB_SETUP.md"
echo ""

read -p "Do you want to push now? (y/n) " -n 1 -r
echo ""
if [[ $REPLY =~ ^[Yy]$ ]]; then
    echo "🚀 Pushing to GitHub..."
    git push -u origin main
    
    if [ $? -eq 0 ]; then
        echo ""
        echo "✅ Successfully pushed to GitHub!"
        echo "🌐 View your repository:"
        echo "   https://github.com/$github_username/$repo_name"
        echo ""
        echo "🎨 Don't forget to:"
        echo "   - Add topics/tags to your repository"
        echo "   - Update the About section"
        echo "   - Add a nice repository image"
        echo "   - Star your own repo! ⭐"
    else
        echo ""
        echo "❌ Push failed. Common issues:"
        echo "   1. Repository doesn't exist on GitHub yet"
        echo "   2. Authentication failed (use Personal Access Token)"
        echo "   3. Network issues"
        echo ""
        echo "📚 See GITHUB_SETUP.md for troubleshooting"
    fi
else
    echo "👍 No problem! Push when you're ready:"
    echo "   git push -u origin main"
fi

echo ""
echo "🌾 Happy coding!"

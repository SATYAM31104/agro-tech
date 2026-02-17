# Contributing to AgroFarm

Thank you for your interest in contributing to AgroFarm! This document provides guidelines for contributing to the project.

## How to Contribute

### Reporting Bugs

If you find a bug, please create an issue with:
- Clear description of the bug
- Steps to reproduce
- Expected vs actual behavior
- Screenshots (if applicable)
- Your environment (OS, Python version, etc.)

### Suggesting Enhancements

We welcome feature suggestions! Please create an issue with:
- Clear description of the feature
- Use case and benefits
- Possible implementation approach

### Pull Requests

1. Fork the repository
2. Create a new branch (`git checkout -b feature/YourFeature`)
3. Make your changes
4. Write/update tests if applicable
5. Update documentation
6. Commit your changes (`git commit -m 'Add YourFeature'`)
7. Push to your branch (`git push origin feature/YourFeature`)
8. Open a Pull Request

### Code Style

- Follow PEP 8 for Python code
- Use meaningful variable names
- Add comments for complex logic
- Write docstrings for functions/classes

### Testing

- Test your changes locally before submitting
- Ensure all existing tests pass
- Add new tests for new features

## Development Setup

```bash
# Clone your fork
git clone https://github.com/yourusername/agro-farm.git
cd agro-farm

# Create virtual environment
python -m venv venv
source venv/bin/activate

# Install dependencies
pip install -r requirements_mac.txt

# Run tests
python -m pytest tests/
```

## Questions?

Feel free to open an issue for any questions or clarifications.

Thank you for contributing! 🌾

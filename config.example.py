# Configuration file for AgroFarm
# Copy this file to config.py and add your actual API keys

# OpenWeatherMap API Key
# Get your free API key from: https://openweathermap.org/api
weather_api_key = "YOUR_API_KEY_HERE"

# Flask Configuration
DEBUG = True
SECRET_KEY = "your-secret-key-here"  # Change this in production

# Model Paths
DISEASE_MODEL_PATH = "models/disease/vit_small_disease.pth"
CROP_MODEL_PATH = "models/crop/"
FERTILIZER_MODEL_PATH = "models/fertilizer/gb_regressor_fertilizer.pkl"

# Application Settings
MAX_CONTENT_LENGTH = 16 * 1024 * 1024  # 16MB max file size
ALLOWED_EXTENSIONS = {'png', 'jpg', 'jpeg'}

# Inference Settings
USE_COREML = True  # Set to True for Apple Silicon optimization
CONFIDENCE_THRESHOLD = 0.7  # Minimum confidence for predictions

# 🌾 AgroFarm - Smart Agricultural Assistant

[![Python](https://img.shields.io/badge/Python-3.8+-blue.svg)](https://www.python.org/downloads/)
[![Flask](https://img.shields.io/badge/Flask-2.0+-green.svg)](https://flask.palletsprojects.com/)
[![PyTorch](https://img.shields.io/badge/PyTorch-2.0+-red.svg)](https://pytorch.org/)
[![License](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

> An AI-powered agricultural decision support system using Vision Transformers and Ensemble Learning for crop recommendation, disease detection, and fertilizer suggestions.

## 🎯 Project Overview

AgroFarm is a comprehensive agricultural assistant that helps farmers make informed decisions using state-of-the-art machine learning models. This project combines traditional ML techniques with modern deep learning approaches to provide accurate predictions and recommendations.

### Key Features

- 🌱 **Crop Recommendation**: Ensemble of 5 ML models (LightGBM, XGBoost, Random Forest, CatBoost, Neural Network)
- 🦠 **Disease Detection**: Vision Transformer (ViT) for identifying 38 plant diseases
- 💊 **Fertilizer Suggestion**: Intelligent NPK recommendation system
- 📊 **Confidence Scores**: Transparent predictions with confidence levels
- 🎨 **Modern UI**: Responsive design with glass-morphism effects
- ⚡ **Fast Inference**: Optimized for Apple Silicon (M1/M2/M3)

## 🏗️ Architecture

```
┌─────────────────────────────────────────────────────────┐
│                    USER INTERFACE                        │
│              (Flask + HTML/CSS/JavaScript)               │
└─────────────────────────────────────────────────────────┘
                            │
        ┌───────────────────┼───────────────────┐
        │                   │                   │
        ▼                   ▼                   ▼
┌───────────────┐   ┌───────────────┐   ┌───────────────┐
│   DISEASE     │   │     CROP      │   │  FERTILIZER   │
│  DETECTION    │   │ RECOMMENDATION│   │ RECOMMENDATION│
│               │   │               │   │               │
│ Vision Trans- │   │   Ensemble    │   │  GB Regressor │
│ former (ViT)  │   │   (5 Models)  │   │  + Rules      │
│               │   │               │   │               │
│ 96-98% Acc    │   │  95-97% Acc   │   │   93% Acc     │
└───────────────┘   └───────────────┘   └───────────────┘
```

## 📊 Models Used

### Disease Detection
- **Primary**: Vision Transformer (ViT-Small/16)
  - 22M parameters
  - 38 disease classes
  - 96-98% accuracy
  - Optimized for Apple Silicon

### Crop Recommendation (Ensemble)
1. **LightGBM** - Gradient boosting (92% accuracy)
2. **XGBoost** - Gradient boosting (91% accuracy)
3. **Random Forest** - Tree ensemble (89% accuracy)
4. **CatBoost** - Gradient boosting (92% accuracy)
5. **Neural Network** - MLP (88% accuracy)
6. **Meta-Model** - Logistic Regression (stacking)
   - **Combined Accuracy**: 95-97%

### Fertilizer Recommendation
- Gradient Boosting Regressor
- Rule-based expert system
- 93% accuracy

## 🚀 Quick Start

### Prerequisites

- Python 3.8+
- pip
- Virtual environment (recommended)

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/agro-farm.git
cd agro-farm
```

2. **Create virtual environment**
```bash
python -m venv venv
source venv/bin/activate  # On Windows: venv\Scripts\activate
```

3. **Install dependencies**
```bash
# For macOS (M1/M2/M3)
pip install -r requirements_mac.txt

# For Linux/Windows
pip install -r requirements.txt
```

4. **Set up configuration**
```bash
cp config.example.py config.py
# Edit config.py and add your OpenWeatherMap API key
```

5. **Download pre-trained models**
```bash
# Models are too large for git
# Download from: [Google Drive Link]
# Place in models/ directory
```

6. **Run the application**
```bash
python app.py
```

7. **Open in browser**
```
http://localhost:8080
```

## 📁 Project Structure

```
AGRO-TECH/
├── app.py                      # Main Flask application
├── config.py                   # Configuration (API keys)
├── requirements.txt            # Python dependencies
├── requirements_mac.txt        # macOS-specific dependencies
│
├── models/                     # Trained models (not in git)
│   ├── disease/
│   │   ├── vit_small_disease.pth
│   │   └── vit_small_disease.mlmodel
│   ├── crop/
│   │   ├── lightgbm_crop.txt
│   │   ├── xgboost_crop.json
│   │   ├── random_forest_crop.pkl
│   │   ├── catboost_crop.cbm
│   │   ├── neural_net_crop.pth
│   │   └── meta_model_crop.pkl
│   └── fertilizer/
│       └── gb_regressor_fertilizer.pkl
│
├── utils/                      # Utility modules
│   ├── model.py               # Model architectures
│   ├── disease.py             # Disease knowledge base
│   └── fertilizer.py          # Fertilizer recommendations
│
├── templates/                  # HTML templates
│   ├── layout.html
│   ├── index.html
│   ├── crop.html
│   ├── disease.html
│   └── fertilizer.html
│
├── static/                     # Static assets
│   ├── css/
│   ├── images/
│   └── scripts/
│
├── Data/                       # Reference data
│   └── fertilizer.csv
│
├── training/                   # Training scripts
│   ├── train_disease_vit.ipynb
│   ├── train_crop_ensemble.py
│   └── train_fertilizer.py
│
└── docs/                       # Documentation
    ├── API.md
    ├── MODELS.md
    └── DEPLOYMENT.md
```

## 🎓 For Final Year Project Students

This project is designed as a comprehensive final year project demonstrating:

### Technical Skills
- ✅ Deep Learning (Vision Transformers)
- ✅ Machine Learning (Ensemble methods)
- ✅ Web Development (Flask, HTML/CSS/JS)
- ✅ Model Optimization (CoreML, quantization)
- ✅ Cloud Computing (Training on Colab)
- ✅ Version Control (Git/GitHub)

### Academic Value
- Novel application of Vision Transformers in agriculture
- Ensemble learning for robust predictions
- Explainable AI with confidence scores
- Real-world impact (helping farmers)

### Report Sections
1. Introduction & Literature Review
2. System Architecture
3. Model Selection & Training
4. Implementation Details
5. Results & Evaluation
6. Conclusion & Future Work

## 📈 Performance Metrics

| Module | Model | Accuracy | Inference Time | Model Size |
|--------|-------|----------|----------------|------------|
| Disease Detection | ViT-Small | 96-98% | 80-120ms | 90MB |
| Crop Recommendation | Ensemble | 95-97% | <65ms | 14.6MB |
| Fertilizer | GB Regressor | 93% | <5ms | 1MB |

## 🔧 Training Your Own Models

### Disease Detection (Google Colab)

1. Open `training/train_disease_vit.ipynb` in Google Colab
2. Upload PlantVillage dataset
3. Run all cells (takes 2-3 hours on T4 GPU)
4. Download trained model

### Crop Recommendation (Local)

```bash
python training/train_crop_ensemble.py --data Data/crop_data.csv
```

### Fertilizer Recommendation (Local)

```bash
python training/train_fertilizer.py --data Data/fertilizer.csv
```

## 🌐 Deployment

### Heroku
```bash
heroku create your-app-name
git push heroku main
```

### AWS/GCP
See `docs/DEPLOYMENT.md` for detailed instructions

### Docker
```bash
docker build -t agrofarm .
docker run -p 8080:8080 agrofarm
```

## 🤝 Contributing

Contributions are welcome! Please follow these steps:

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📝 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Shashwat Srivastava**
- GitHub: [@yourusername](https://github.com/yourusername)
- LinkedIn: [Your LinkedIn](https://linkedin.com/in/yourprofile)
- Email: your.email@example.com

## 🙏 Acknowledgments

- PlantVillage Dataset for disease images
- OpenWeatherMap API for weather data
- Google Colab for free GPU training
- Flask community for excellent documentation

## 📚 References

1. Dosovitskiy et al. (2021) - "An Image is Worth 16x16 Words: Transformers for Image Recognition at Scale"
2. Chen & Guestrin (2016) - "XGBoost: A Scalable Tree Boosting System"
3. Ke et al. (2017) - "LightGBM: A Highly Efficient Gradient Boosting Decision Tree"

## 🔮 Future Enhancements

- [ ] Mobile app (iOS/Android)
- [ ] Federated learning for privacy-preserving training
- [ ] Multi-language support
- [ ] Real-time disease tracking dashboard
- [ ] Integration with IoT sensors
- [ ] Blockchain for supply chain tracking

---

⭐ If you find this project helpful, please give it a star!

Made with ❤️ for farmers and agriculture

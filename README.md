# 🌱 Cotton Disease Detection Web App

A modern web application for detecting cotton diseases using AI. This app uses a ResNet50-based model to classify cotton images into 4 categories: diseased cotton leaf, diseased cotton plant, fresh cotton leaf, and fresh cotton plant.

## 🚀 Quick Start

### **Option 1: Easy Setup (Recommended)**

**For Mac/Linux:**
```bash
chmod +x run.sh
./run.sh
```

**For Windows:**
```cmd
run.bat
```

### **Option 2: Manual Setup**

1. **Install Python 3** (if not already installed)
   - Download from: https://www.python.org/downloads/

2. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

3. **Run the app:**
   ```bash
   python app.py
   ```

4. **Open your browser:**
   - Go to: `http://localhost:8080`

## 🌐 Access the Web App

Once running, open your browser and go to:
**http://localhost:8080**

## ✨ Features

- 🧠 **AI-Powered Detection**: Uses ResNet50 deep learning model
- 📱 **Modern UI**: Beautiful, responsive interface with drag-and-drop functionality
- ⚡ **Fast Results**: Get instant predictions with confidence scores
- 📊 **Detailed Analysis**: View probability scores for all disease categories
- 🔒 **Secure**: File validation and error handling
- 📱 **Mobile Friendly**: Responsive design that works on all devices

## 🌿 Disease Categories

The app can classify cotton images into 4 categories:
1. **Diseased Cotton Leaf**
2. **Diseased Cotton Plant**
3. **Fresh Cotton Leaf**
4. **Fresh Cotton Plant**

## 📁 Project Structure

```
cotton-disease-webapp/
├── app.py                 # Main Flask application
├── templates/
│   └── index.html        # Web interface
├── requirements.txt       # Python dependencies
├── run.sh                # Mac/Linux setup script
├── run.bat               # Windows setup script
└── README.md             # This file
```

## 🔧 Troubleshooting

### **Port Already in Use**
If port 8080 is busy, the app will show an error. Try:
- Close other applications using port 8080
- Or modify `app.py` to use a different port (e.g., `port=8081`)

### **Python Not Found**
- Make sure Python 3 is installed
- On Windows, you might need to use `python` instead of `python3`

### **Dependencies Installation Failed**
- Check your internet connection
- Try: `pip install --upgrade pip`
- Then: `pip install -r requirements.txt`

### **"Website Not Secured" Warning**
- This is normal for local development servers
- Click "Advanced" → "Proceed to localhost" (or similar)
- The app uses HTTP, not HTTPS (which is fine for local testing)

## 🎯 How to Use

1. **Upload an Image**
   - Drag and drop an image onto the upload area
   - Or click to browse and select an image
   - Supported formats: JPG, PNG, and other common image formats

2. **Analyze the Image**
   - Click the "Analyze Image" button
   - Wait for the AI to process your image (1-3 seconds)

3. **View Results**
   - See the predicted disease category with confidence percentage
   - View detailed probability scores for all 4 categories
   - Results are displayed with visual probability bars

## 🔬 Technical Details

- **Framework**: Flask (Python web framework)
- **AI Model**: ResNet50 (currently running in demo mode)
- **Frontend**: HTML5, CSS3, JavaScript
- **Image Processing**: PIL (Python Imaging Library)
- **Port**: 8080 (configurable)

## 📝 Demo Mode

This version runs in **demo mode** with mock predictions. To use the real AI model:

1. Place your trained `model_resnet50.h5` file in the same directory as `app.py`
2. The app will automatically detect and use the real model

## 🌐 Sharing with Others

### **Local Network Sharing**
To share with others on the same WiFi:
1. Find your computer's IP address
2. Share: `http://[YOUR_IP]:8080`

### **Internet Sharing**
For sharing worldwide, consider:
- **ngrok**: `ngrok http 8080`
- **Heroku**: Deploy to cloud
- **Railway**: Easy cloud deployment

## 📞 Support

If you encounter any issues:
1. Check the troubleshooting section above
2. Ensure Python 3 and pip are installed
3. Check that port 8080 is available
4. Verify all dependencies are installed correctly

## 🎉 Enjoy!

Your Cotton Disease Detection Web App is ready to use! Upload cotton images and get instant AI-powered disease predictions. 🌱✨

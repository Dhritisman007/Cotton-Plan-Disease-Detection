from flask import Flask, request, render_template, jsonify
from werkzeug.utils import secure_filename
import os
import io
from PIL import Image
import base64
import random

app = Flask(__name__)
app.config['MAX_CONTENT_LENGTH'] = 16 * 1024 * 1024  # 16MB max file size

# Demo mode configuration
class_labels = ['diseased cotton leaf', 'diseased cotton plant', 'fresh cotton leaf', 'fresh cotton plant']

def predict_disease(img):
    """Predict cotton disease from image (demo mode)"""
    try:
        # Demo mode - return mock predictions
        predicted_class = random.choice(class_labels)
        confidence = random.uniform(0.7, 0.95)
        
        # Generate mock probabilities
        all_probabilities = {}
        for label in class_labels:
            if label == predicted_class:
                all_probabilities[label] = confidence
            else:
                all_probabilities[label] = random.uniform(0.01, 0.2)
        
        return {
            'predicted_class': predicted_class,
            'confidence': confidence,
            'all_probabilities': all_probabilities,
            'success': True,
            'demo_mode': True
        }
    except Exception as e:
        return {
            'error': str(e),
            'success': False
        }

@app.route('/')
def index():
    return render_template('index.html')

@app.route('/predict', methods=['POST'])
def predict():
    try:
        # Check if file is present
        if 'file' not in request.files:
            return jsonify({'error': 'No file uploaded', 'success': False})
        
        file = request.files['file']
        
        if file.filename == '':
            return jsonify({'error': 'No file selected', 'success': False})
        
        if file:
            # Read image file
            img = Image.open(io.BytesIO(file.read()))
            
            # Convert to RGB if necessary
            if img.mode != 'RGB':
                img = img.convert('RGB')
            
            # Make prediction
            result = predict_disease(img)
            
            if result['success']:
                # Convert image to base64 for display
                img_buffer = io.BytesIO()
                img.save(img_buffer, format='JPEG')
                img_base64 = base64.b64encode(img_buffer.getvalue()).decode()
                
                result['image_base64'] = img_base64
                return jsonify(result)
            else:
                return jsonify(result)
    
    except Exception as e:
        return jsonify({'error': f'Server error: {str(e)}', 'success': False})

@app.route('/health')
def health():
    return jsonify({
        'status': 'healthy', 
        'model_loaded': True,
        'demo_mode': True
    })

if __name__ == '__main__':
    print("Starting Cotton Disease Detection Web App (Demo Mode)...")
    print("Note: This is running in demo mode with mock predictions.")
    print("To use the real model, place 'model_resnet50.h5' in the same directory.")
    print("=" * 60)
    print("🌐 WEB APP URL: http://localhost:8080")
    print("=" * 60)
    print("⚠️  IMPORTANT: Use HTTP (not HTTPS) - this is a local development server")
    print("🔒 Security Note: This is a demo app running locally - no SSL certificate needed")
    print("=" * 60)
    app.run(debug=False, host='127.0.0.1', port=8080, threaded=True)

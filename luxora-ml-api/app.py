from flask import Flask, request, jsonify
import tensorflow as tf
from PIL import Image
import numpy as np

# 👈 مهم جدًا لو الموديل ConvNeXt
from tensorflow.keras.applications.convnext import preprocess_input

app = Flask(__name__)

print("🔥 Loading model...")
model = tf.keras.models.load_model('Luxora_Final_Model_v1.keras')
print("✅ Model loaded!")

class_names = [
    'Colossoi of Memnon',
    'Hatshepsut Temple',
    'Karnak Precinct',
    'Luxor Temple'
]

@app.route('/predict', methods=['POST'])
def predict():
    try:
        if 'image' not in request.files:
            return jsonify({'error': 'No image uploaded'}), 400
        
        file = request.files['image']

        # ✅ preprocessing الصح
        img = Image.open(file).convert('RGB').resize((224, 224))
        img_array = np.array(img, dtype=np.float32)

        # ❗ بدل /255 استخدمي ده
        img_array = preprocess_input(img_array)

        img_array = np.expand_dims(img_array, axis=0)

        # 🤖 prediction
        predictions = model.predict(img_array)

        # ❗ جربي الاتنين دول (حسب الموديل)
        # score = tf.nn.softmax(predictions[0]).numpy()
        score = predictions[0]

        idx = int(np.argmax(score))

        return jsonify({
            'prediction': class_names[idx],
            'confidence': round(float(score[idx]) * 100, 2)
        })

    except Exception as e:
        return jsonify({'error': str(e)}), 500


if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000)
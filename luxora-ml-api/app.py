from flask import Flask, request, jsonify
import tensorflow as tf
from ultralytics import YOLO
from PIL import Image
import numpy as np
import io
from tensorflow.keras.applications.convnext import preprocess_input

app = Flask(__name__)
API_PREFIX = "/api"

# =========================
# Models
# =========================
print("🔥 Loading Places model...")
model1 = tf.keras.models.load_model('models/Luxora_Final_Model_v1.keras')
print("✅ Places model loaded!")

class_names_1 = [
    'Colossoi of Memnon',
    'Hatshepsut Temple',
    'Karnak Precinct',
    'Luxor Temple'
]

print("🔥 Loading YOLO model...")
model2 = YOLO("models/best.pt")
print("✅ YOLO model loaded!")


# =========================
# 🧠 Normalize (IMPORTANT FIX)
# =========================
def normalize(text):
    return text.strip().lower()


def norm_set(items):
    """normalize full set safely"""
    return frozenset(normalize(x) for x in items)


# =========================
# 📚 Translations (FIXED KEYS)
# =========================
translations = {
    norm_set(['Ramses']): "Ramesses II, commonly known as Ramesses the Great, was the third pharaoh of the Nineteenth Dynasty of Egypt. Ramesses II is regarded as the greatest, most celebrated, and most powerful pharaoh of the New Kingdom, which itself was the most powerful period of ancient Egypt.",

    norm_set(['Ramses', 'Amun']):
        "In this ritual relief, Pharaoh Ramesses II is depicted in a pious stance, offering incense or libations to the supreme deity Amun-Ra. The king is often seen wearing his Khepresh (Blue Crown) and royal kilt, while Amun-Ra stands before him adorned in the iconic Shuti (double-plumed crown), symbolizing his role as the King of the Gods. This scene represents the divine exchange at the heart of Egyptian kingship: the pharaoh maintains Ma’at (universal order) through his devotion, and in return, the god bestows life, strength, and a prosperous reign upon the sovereign. The composition is framed by monumental statues and intricate cartouches, serving as a permanent stone record of the king's legitimacy and his direct connection to the divine.",

    norm_set(['Ramses', 'Amun', 'Mut']):
        "In this scene, the composition expands to feature the Theban Triad, depicting Ramesses II in the presence of the divine couple, Amun-Ra and Mut. The Pharaoh is typically positioned at one end of the grouping, offering symbols of authority or food to Amun-Ra, who occupies the central or primary position with his tall, double-plumed crown. Standing behind or beside Amun is the goddess Mut, the Great Mother, recognizable by her vulture headdress. The interaction highlights a familial divine hierarchy; as Ramesses honors the (father) (Amun) and the (mother) (Mut), he reinforces his own status as their earthly (son) and legitimate heir.",

    norm_set(['Ramses', 'Amun', 'Horus']):
        "the scene depicts Ramesses II positioned between Amun-Ra and Horus, a composition that emphasizes the Pharaoh’s divine legitimacy and his protection by the gods. Horus, the falcon-headed god of the sky, is typically shown wearing the Double Crown, while Amun-Ra stands with his characteristic twin-plumed headdress. Together, they are often portrayed in the act of blessing the King or leading him into the sanctuary, signaling his right to rule both the physical and spiritual realms.",

    norm_set(['Alexander']):
        "In the Granite Sanctuary of Luxor Temple, Alexander the Great is depicted in traditional Pharaonic relief, a stylistic choice by the Macedonian king to solidify his legitimacy as a true Egyptian ruler. He is portrayed in the classic Pharaonic profile, often wearing the Khepresh or the Double Crown, standing in a ritualized posture before a table of offerings.",

    norm_set(['Alexander', 'Amun']):
        "In these reliefs, Alexander the Great is depicted performing sacred rites before Amun-Ra, often in his ithyphallic form as Amun-Min. Alexander is typically shown offering incense, flowers, or libations, dressed in the traditional Egyptian royal regalia to symbolize his status as the (Son of Amun.) The deity stands as the recipient of these gifts, characterized by his tall double-plumed crown and a raised arm holding a flail. This interaction serves as a visual bridge between Macedonian rule and Egyptian religious tradition, portraying the foreign conqueror as a pious protector of the ancient faith.",

    norm_set(['Alexander', 'Amun', 'Horus']):
        ": In this scene, Alexander the Great stands in the company of Amun-Ra and Horus, a grouping that reinforces his status as a divinely chosen Pharaoh. Alexander is depicted in traditional Egyptian royal attire, often positioned between the two deities to receive their joint blessing. Amun-Ra, identifiable by his tall double-plumed crown, represents the supreme source of royal power, while the falcon-headed Horus provides the celestial protection and legitimacy associated with the living King. Together, they are often shown placing their hands on Alexander or presenting him with the Ankh (symbol of life), visually integrating the Macedonian ruler into the ancient cycle of kingship.",

    norm_set(['Uniting Scene']):
        "The Uniting of the Two Lands, known as the Sema-Tawy scene, is a powerful symbolic composition frequently found on the thrones of colossal statues or the bases of temple walls. The scene features two figures—often the Nile god Hapy in duplicate, or a combination of deities like Horus and Seth—standing on either side of a central pole. They are shown tying together the long-stemmed lotus (representing Upper Egypt) and the papyrus (representing Lower Egypt) around a central sema hieroglyph, which itself translates to (union).",

    # 🔥 IMPORTANT FIX HERE (singular + normalized)
    norm_set(['Son of Ramses']):
        "The Sons of Ramesses scene is a grand, repetitive composition typically found on the exterior walls or pylons of temples like Luxor or the Ramesseum. It depicts a long procession of the Pharaoh’s many sons, arranged in a strict, linear hierarchy based on their birth order. Each prince is shown in a standardized (walking) profile, wearing the Side-lock of Youth (a thick braid on the side of a shaven head) and holding a ceremonial fan or a scepter. Despite the uniform appearance of their bodies, each figure is individualized by a unique hieroglyphic inscription above or beside them, identifying them by name and title, such as the famous Prince Khaemwaset.",

    norm_set(['Asiatics']):
        "These reliefs represent the diverse populations of the Levant, including the Canaanites, Amorites, and Hittites, with whom Egypt frequently clashed during the 18th and 19th Dynasties. Historically, these scenes often commemorate major military campaigns, such as the Battle of Kadesh or the suppression of revolts in Retjenu. These captives symbolized the Pharaoh’s success in securing the northern frontiers and the lucrative trade paths that brought cedar, silver, and lapis lazuli into Egypt. Unlike the southern campaigns which were often focused on resource extraction, the northern depictions reflected the complex geopolitical rivalry between the Egyptian Empire and the other great powers of the Near East, serving as a public record of the Pharaoh’s role as the supreme defender against foreign encroachment.",

    norm_set(['Africans']):
        "These figures historically represent the people of Kush and various Nubian chiefdoms located to the south of Egypt. Their presence in temple reliefs served as a permanent political statement regarding the Pharaoh’s control over the gold-rich regions of the south and the vital trade routes leading into sub-Saharan Africa. During the New Kingdom, particularly under Ramesses II, these depictions were less about recording a single battle and more about reinforcing the concept of the Pharaoh as the (Universal Overlord.) The inclusion of these captives on temple pylons functioned as a religious (magical) protection; by depicting the enemies of Egypt as eternally bound and subdued, the Egyptians believed they were ensuring the actual stability and security of their borders through divine decree.",

    norm_set(['Werethekau']):
        "This scene represents the ritual of divine legitimation, where the goddess Werethekau is depicted conferring royal authority upon the Pharaoh. Known as the (Great of Magic,) her primary historical role in temple iconography is to act as the protector and personification of the royal crowns. She is often shown in coronation sequences, where she stands behind or beside the King to facilitate the transition of power and ensure his physical and spiritual safety. By including Werethekau in this composition, the relief provides a formal record of the Pharaoh’s divine right to rule, emphasizing that his sovereignty is sanctioned and maintained by the fundamental magical forces of the state.",

    norm_set(['Monkeys']):
        "This scene represents the solar cycle and the eternal rebirth of the sun, characterized by the presence of sacred baboons (often referred to as the (Adoring Baboons)) carved into the pedestal of the obelisk. Historically, these monkeys represent the (Eastern Souls) who, according to Egyptian belief, were the first to witness and hail the rising sun each morning. Their raised arms signify a gesture of worship and transformation, as their chattering at dawn was interpreted by the Egyptians as a ritual hymn to the god Ra as he emerged from the underworld. By placing these figures at the base of an obelisk—which itself is a stylized ray of sun—the relief anchors the monument in a perpetual state of solar adoration, ensuring that the Pharaoh’s monument is spiritually revitalized at every sunrise."
}


# =========================
# Route 1 → Places
# =========================
@app.route(f'{API_PREFIX}/predict', methods=['POST'])
def predict_places():
    try:
        if 'image' not in request.files:
            return jsonify({'error': 'No image uploaded'}), 400

        file = request.files['image']

        img = Image.open(file).convert('RGB').resize((224, 224))
        img_array = np.array(img, dtype=np.float32)

        img_array = preprocess_input(img_array)
        img_array = np.expand_dims(img_array, axis=0)

        predictions = model1.predict(img_array)[0]
        idx = int(np.argmax(predictions))

        return jsonify({
            'model': 'places',
            'prediction': class_names_1[idx],
            'confidence': round(float(predictions[idx]) * 100, 2)
        })

    except Exception as e:
        return jsonify({'error': str(e)}), 500


# =========================
# Route 2 → YOLO (FIXED FINAL)
# =========================
@app.route(f'{API_PREFIX}/predict-yolo', methods=['POST'])
def predict_yolo():
    try:
        if 'image' not in request.files:
            return jsonify({'error': 'No image provided'}), 400

        file = request.files['image']
        img = Image.open(io.BytesIO(file.read())).convert('RGB')

        results = model2.predict(source=img, verbose=False)

        detected_names = set()

        if results and results[0].boxes is not None:
            for box in results[0].boxes:
                class_id = int(box.cls.item())
                class_name = model2.names.get(class_id, f"class_{class_id}")
                detected_names.add(normalize(class_name))

        if not detected_names:
            return jsonify({
                'model': 'yolo',
                'detected_objects': [],
                'translation': 'No figures detected.'
            })

        current_set = frozenset(detected_names)

        # =========================
        # PERFECT MATCH ONLY
        # =========================
        translation = translations.get(current_set)

        # =========================
        # SMART FALLBACK (subset match)
        # =========================
        if not translation:
            for key in translations:
                if key.issubset(current_set) or current_set.issubset(key):
                    translation = translations[key]
                    break

        # =========================
        # FINAL FALLBACK
        # =========================
        if not translation:
            translation = " ".join(
                translations.get(norm_set([name]), f"Info about {name}.")
                for name in detected_names
            )

        return jsonify({
            'model': 'yolo',
            'detected_objects': list(detected_names),
            'translation': translation
        })

    except Exception as e:
        return jsonify({'error': str(e)}), 500


# =========================
# Run
# =========================
if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
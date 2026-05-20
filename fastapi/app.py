from fastapi import FastAPI, File, UploadFile

import tensorflow as tf
import numpy as np

from PIL import Image

import io

# create fastapi app

app = FastAPI()

# load trained model

model = tf.keras.models.load_model(
    "E:/AI/Deep Learning/CNN/model/brain_tumor_model.h5"
)


# class labels

classes = [

    "glioma",

    "meningioma",

    "notumor",

    "pituitary"
]


# image settings

IMAGE_SIZE = 128

# image preprocessing

def preprocess_image(image):

    # convert image to RGB
    image = image.convert("RGB")

    # resize image
    image = image.resize(
        (IMAGE_SIZE, IMAGE_SIZE)
    )

    # Convert image to array
    image_array = tf.keras.preprocessing.image.img_to_array(
        image
    )

    # Normalize image
    image_array = image_array / 255.0

    # Add batch dimension
    image_array = np.expand_dims(
        image_array,
        axis=0
    )

    return image_array

# home route

@app.get("/")
def home():

    return {

        "message": "Brain Tumor Detection API Running"
    }

# prediction route

@app.post("/predict")
async def predict(

    file: UploadFile = File(...)
):

    try:

        # Read image bytes
        contents = await file.read()

        # Convert bytes -> image
        image = Image.open(
            io.BytesIO(contents)
        )

        # Preprocess image
        processed_image = preprocess_image(
            image
        )

        # Model prediction
        prediction = model.predict(
            processed_image
        )

        # Get highest probability
        predicted_index = np.argmax(
            prediction
        )

        predicted_class = classes[
            predicted_index
        ]

        confidence = float(
            np.max(prediction) * 100
        )

        # Return result
        return {

            "prediction": predicted_class,

            "confidence": round(
                confidence,
                2
            )
        }

    except Exception as e:

        return {

            "error": str(e)
        }
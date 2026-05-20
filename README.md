# Brain Tumor Detection System using CNN

A professional AI-powered Brain Tumor Detection System built using:

- TensorFlow / Keras
- Convolutional Neural Networks (CNN)
- FastAPI
- Flutter

The system detects brain tumors from MRI scans and classifies them into:

- Glioma
- Meningioma
- Pituitary
- No Tumor

---

# Dataset

| Property | Details |
|---|---|
| Dataset Name | Brain Tumor MRI Dataset |
| Author | Masoud Nickparvar |
| Source | Kaggle |
| Classes | 4 |
| Type | MRI Brain Scans |

Dataset Link:

https://www.kaggle.com/datasets/masoudnickparvar/brain-tumor-mri-dataset

---

# Technologies Used

| Category | Technologies |
|---|---|
| AI / ML | TensorFlow, Keras |
| Backend | FastAPI, Uvicorn |
| Frontend | Flutter |
| Image Processing | Pillow, NumPy |
| Visualization | Matplotlib |

---

# Dataset Classes

| Index | Class |
|---|---|
| 0 | Glioma |
| 1 | Meningioma |
| 2 | No Tumor |
| 3 | Pituitary |

---

# Features

| Feature | Description |
|---|---|
| MRI Classification | Detects tumor type from MRI image |
| CNN Model | Deep learning image classification |
| FastAPI Backend | REST API prediction system |
| Flutter Frontend | Mobile application |
| Real-time Prediction | Instant tumor prediction |
| Confidence Score | Displays prediction confidence |
| Image Upload | Upload MRI scans |
| Medical UI | Professional Flutter design |

---

# Install Dependencies

## Python Libraries

```bash id="jlwm1"
pip install tensorflow fastapi uvicorn python-multipart pillow numpy matplotlib
```

---

# Train the CNN Model

Run:

```bash id="jlwm2"
python train_model.py
```

The trained model will be saved as:

```text id="jlwm3"
brain_tumor_model.h5
```

or

```text id="jlwm4"
brain_tumor_model.keras
```

---

# Run FastAPI Server

Run:

```bash id="jlwm5"
uvicorn main:app --host 0.0.0.0 --port 8000
```

Backend Server:

```text id="jlwm6"
http://127.0.0.1:8000
```

Swagger Documentation:

```text id="jlwm7"
http://127.0.0.1:8000/docs
```

---

# Find Your PC IP Address

Run:

```bash id="jlwm8"
ipconfig
```

Look for:

```text id="jlwm9"
IPv4 Address
```

Example:

```text id="jlwm0"
192.168.1.5
```

---

# Flutter API URL

Use your PC IP Address:

```text id="jjlwm1"
http://192.168.1.5:8000/predict
```

IMPORTANT:
- PC and mobile phone must be connected to the same WiFi network.

---

# Android Emulator URL

If using Android Emulator:

```text id="jjlwm2"
http://10.0.2.2:8000/predict
```

---

# API Endpoint

| Method | Endpoint | Description |
|---|---|---|
| POST | /predict | Predict brain tumor class |

---

# Request Type

```text id="jjlwm3"
multipart/form-data
```

Field Name:

```text id="jjlwm4"
file
```

---

# Example API Response

```json id="jjlwm5"
{
  "prediction": "glioma",
  "confidence": 98.42
}
```

---

# MRI Image Preprocessing

The model performs:

- RGB conversion
- Image resizing
- Pixel normalization
- Batch dimension expansion

Normalization Formula:

:contentReference[oaicite:0]{index=0}

---

# Deep Learning Techniques Used

| Technique | Purpose |
|---|---|
| CNN | Feature extraction |
| BatchNormalization | Training stability |
| Dropout | Reduce overfitting |
| EarlyStopping | Automatic training stop |
| ReduceLROnPlateau | Learning rate optimization |
| Softmax | Multi-class probability output |

Softmax Formula:

:contentReference[oaicite:1]{index=1}

---

# Future Improvements

- Transfer Learning
- EfficientNet Integration
- Grad-CAM Heatmaps
- Firebase Storage
- Authentication System
- Cloud Deployment
- Doctor Dashboard

---

# License

This project is developed for educational and research purposes.

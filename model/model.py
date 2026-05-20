import tensorflow as tf
from tensorflow.keras.preprocessing.image import ImageDataGenerator
from tensorflow.keras.layers import GlobalAveragePooling2D
from tensorflow.keras.layers import (
    Conv2D,
    MaxPooling2D,
    Flatten,
    Dense,
    Dropout,
    BatchNormalization
)
from tensorflow.keras.models import Sequential
from tensorflow.keras.callbacks import EarlyStopping
import matplotlib.pyplot as plt



image_size = 128
batch_size = 32

train_path = '/kaggle/input/datasets/masoudnickparvar/brain-tumor-mri-dataset/Training'

test_path = '/kaggle/input/datasets/masoudnickparvar/brain-tumor-mri-dataset/Testing'

train_datagen = ImageDataGenerator(

    rescale=1.0/255,

    rotation_range=5,

    zoom_range=0.05,

    width_shift_range=0.05,

    height_shift_range=0.05
)

test_datagen= ImageDataGenerator(
    rescale= 1.0/255
)

train_generator= train_datagen.flow_from_directory(
    train_path,
    target_size=(image_size, image_size),
    batch_size= batch_size,
    class_mode='categorical'
)

test_generator= test_datagen.flow_from_directory(
    test_path,
    target_size=(image_size, image_size),
    batch_size= batch_size,
    class_mode= 'categorical'
)

print("\nClass Labels:")
print(train_generator.class_indices)


model = Sequential([

    Conv2D(32, (3,3), activation='relu', input_shape=(128,128,3)),
    BatchNormalization(),
    MaxPooling2D(2,2),

    Conv2D(64, (3,3), activation='relu'),
    BatchNormalization(),
    MaxPooling2D(2,2),

    Conv2D(128, (3,3), activation='relu'),
    BatchNormalization(),
    MaxPooling2D(2,2),

    Conv2D(256, (3,3), activation='relu'),
    BatchNormalization(),
    MaxPooling2D(2,2),

    GlobalAveragePooling2D(),

    Dense(128, activation='relu'),
    Dropout(0.5),

    Dense(64, activation='relu'),
    Dropout(0.3),

    Dense(4, activation='softmax')
])

model.compile(
    optimizer= 'adam',
    loss='categorical_crossentropy',
    metrics=['accuracy']
)

early_stop = EarlyStopping(
    monitor='val_loss',
    patience=5,
    restore_best_weights=True
)


history= model.fit(
    train_generator,
    validation_data= test_generator,
    epochs= 30,
    callbacks=[early_stop]
)


model.save("brain_tumor_model.h5")

print("\nModel Saved Successfully!")

# EVALUATE MODEL

loss, accuracy = model.evaluate(test_generator)

print(f"\nTest Accuracy: {accuracy * 100:.2f}%")


# PLOT ACCURACY GRAPH

plt.plot(history.history['accuracy'])

plt.plot(history.history['val_accuracy'])

plt.title('Model Accuracy')

plt.xlabel('Epoch')

plt.ylabel('Accuracy')

plt.legend(['Train', 'Validation'])

plt.show()


# PLOT LOSS GRAPH

plt.plot(history.history['loss'])

plt.plot(history.history['val_loss'])

plt.title('Model Loss')

plt.xlabel('Epoch')

plt.ylabel('Loss')

plt.legend(['Train', 'Validation'])

plt.show()
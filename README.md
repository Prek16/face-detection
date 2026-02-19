# Face Mask Detection with Machine Learning

A deep learning project that detects whether a person is wearing a face mask using MobileNetV2 and OpenCV.

## Dataset Structure

Create a `dataset` folder with two subdirectories:
```
dataset/
├── with_mask/
│   └── (images of people wearing masks)
└── without_mask/
    └── (images of people not wearing masks)
```

## Face Detector Model

Download the pre-trained face detector model:
1. Create a `face_detector` directory
2. Download files:
   - `deploy.prototxt`
   - `res10_300x300_ssd_iter_140000.caffemodel`

From: https://github.com/opencv/opencv/tree/master/samples/dnn/face_detector

## Installation

```bash
pip install -r requirements.txt
```

## Usage

### 1. Train the Model

```bash
python train_mask_detector.py
```

### 2. Detect on Images

```bash
python detect_mask_image.py --image examples/example_01.jpg
```

### 3. Real-time Video Detection

```bash
python detect_mask_video.py
```

Press 'q' to quit the video stream.

## Model Architecture

- Base Model: MobileNetV2 (pre-trained on ImageNet)
- Custom Head: AveragePooling2D → Flatten → Dense(128) → Dropout(0.5) → Dense(2)
- Optimizer: Adam
- Loss: Binary Crossentropy

## Results

The model achieves high accuracy in detecting face masks in real-time video streams and static images.

## Reference

Based on tutorial: https://amanxai.com/2020/11/17/face-mask-detection-with-machine-learning/

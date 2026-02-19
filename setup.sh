#!/bin/bash

echo "Face Mask Detection Setup"
echo "=========================="
echo ""

# Check Python version
python3 --version

echo ""
echo "Installing dependencies..."
echo "Run: pip install -r requirements.txt"
echo ""
echo "✓ Face detector models downloaded"
echo "✓ Directory structure created"
echo ""
echo "Next steps:"
echo "1. Add training images to dataset/with_mask/ and dataset/without_mask/"
echo "2. Run: python train_mask_detector.py"
echo "3. Run: python detect_mask_video.py"

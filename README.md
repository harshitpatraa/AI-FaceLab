<div align="center">
  <h1>Deepfake Project AIMS</h1>
  
  [![Python](https://img.shields.io/badge/Python-3.10%2B-blue?style=for-the-badge&logo=python&logoColor=white)](https://www.python.org/)
  [![PySide6](https://img.shields.io/badge/PySide6-GUI-green?style=for-the-badge&logo=qt&logoColor=white)](https://doc.qt.io/qtforpython-6/)
  [![ONNX](https://img.shields.io/badge/ONNX_Runtime-GPU-orange?style=for-the-badge)](https://onnxruntime.ai/)
  [![CUDA](https://img.shields.io/badge/CUDA-11.8%2B-76B900?style=for-the-badge&logo=nvidia&logoColor=white)](https://developer.nvidia.com/cuda-toolkit)
</div>
<br>

## Overview

This is a state-of-the-art, real-time face replacement pipeline. Built from the ground up to prioritize **performance, hardware acceleration, and an elegant user experience**, it sets a new standard for local AI media manipulation.

The framework is wrapped in a completely bespoke, responsive **Material Design UI** (featuring dynamic grid reflowing and real-time Dark/Light mode switching), ensuring that professional-grade AI tools remain highly accessible.

---

## Media

Demo Video 


https://github.com/user-attachments/assets/e5fe778c-32b0-49d4-bf1f-365400c2ff87


Screenshot

<img width="1905" height="1007" alt="Image" src="https://github.com/user-attachments/assets/be853504-4014-473b-ba38-34ff09f7778b" />


Light Mode

<img width="1918" height="992" alt="Image" src="https://github.com/user-attachments/assets/bd3c6ee5-53f4-460a-b22f-09f399ac5ec7" />


Dark Mode

<img width="1918" height="1017" alt="Image" src="https://github.com/user-attachments/assets/84b37876-21dc-4487-942a-95930651117f" />

---

## Core Technology Stack

Leverages a highly optimized pipeline combining multiple specialized AI models and frameworks:

- **Identity Extraction**: Utilizes **InsightFace** for high-fidelity 512D facial embedding extraction, ensuring identity preservation across extreme poses and dynamic lighting conditions.
- **Inference Engine**: Powered by **ONNX Runtime**. Supports multiple dynamic Execution Providers (CUDA, TensorRT, DirectML, and CoreML) to squeeze maximum TFLOPS out of your specific hardware architecture.
- **Image Processing**: Hardware-accelerated matrix operations and frame interpolation via **OpenCV** and **NumPy**.
- **User Interface**: Built on **PySide6 (Qt for Python)**. Features a custom CSS-driven theme engine, responsive layouts, and multi-threaded background workers to ensure the UI never locks up during heavy tensor operations.
- **Safety**: Integrates **OpenNSFW2** (TensorFlow-based) to automatically scan and block explicit content generation at the tensor level, ensuring ethical compliance.
- **Media Encoding**: Lossless audio stitching and frame-by-frame synthesis powered by embedded **FFmpeg** binaries.

---

## System Requirements

To achieve real-time webcam performance (30+ FPS), dedicated hardware is strongly recommended.

| Component | Minimum Specification | Recommended Specification |
| :--- | :--- | :--- |
| **OS** | Windows 10/11, Ubuntu 20.04+, macOS 12+ | Windows 11 / Ubuntu 22.04 |
| **CPU** | Intel Core i5 / AMD Ryzen 5 | Intel Core i7 / AMD Ryzen 7 / Apple M2 |
| **RAM** | 8 GB DDR4 | 16 GB DDR5 |
| **GPU** | Intel UHD Graphics (CPU fallback) | **NVIDIA RTX 3060 / 4050 or higher (6GB+ VRAM)** |
| **Storage** | 4 GB available space | NVMe Gen4 SSD |

*Note for NVIDIA Users*: Ensure you have **CUDA Toolkit 11.8+** and **cuDNN 8.5+** correctly installed and mapped to your system PATH to enable the CUDA Execution Provider.

---

## Installation Guide

### 1. Environment Setup
It is highly recommended to use an isolated Python environment to prevent dependency conflicts.

```bash
# Clone the repository
git clone https://github.com/shauryasuyal/Deepfake-Project.git
cd Deepfake-Project

# Create and activate a Virtual Environment
python -m venv venv

# Windows:
call venv\Scripts\activate.bat
# Linux / macOS:
source venv/bin/activate
```

### 2. Dependency Installation
Install the core requirements via pip. The provided `requirements.txt` is strictly pinned for cross-platform stability.

```bash
pip install -r requirements.txt
```

*(Optional)* For maximum NVIDIA GPU performance, ensure the correct version of ONNX Runtime GPU is bound:
```bash
pip uninstall onnxruntime onnxruntime-gpu
pip install onnxruntime-gpu==1.16.3 --index-url=https://pkgs.dev.azure.com/onnxruntime/onnxruntime/_packaging/onnxruntime-cuda-12/pypi/simple
```

### 3. Model Weights
Utilizes massive pre-trained neural networks. Upon your first execution, the pipeline will automatically fetch and verify the required `.onnx` and `.pth` checkpoint files (approx. ~1.5 GB). 

---

## Usage

Launch the GUI application by running the entry point script:

```bash
python run.py
```

### Workflow
1. **Source Selection**: Click or drag-and-drop a high-resolution, front-facing image of your desired identity.
2. **Target Selection**: Select a target static image, video file, or initialize your local Webcam feed.
3. **Execution**: Click the **Start/Live** button. For videos, frames are dynamically extracted, processed asynchronously, and losslessly stitched back together with the original audio track.

---

## Ethics & Disclaimer

**Developed strictly for research, developmental, and educational purposes.** 

<div align="center">
  <br>
 
</div>

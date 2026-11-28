# FPGA-Based Real-Time Sobel Edge Detection

An FPGA-based real-time image processing system implementing **Sobel edge detection** using the OV7670 camera module and VGA display output. The system captures image data, performs grayscale processing and spatial downsampling, applies a streaming Sobel edge detection algorithm, and displays the processed output through a VGA interface.

**Technologies:** Verilog HDL | FPGA | OV7670 | VGA | Sobel Operator | Digital Image Processing

---

## Overview

This project implements a hardware-accelerated Sobel edge detection pipeline on an FPGA.

The system captures image data from an OV7670 camera, reduces the image resolution from 640 × 480 to 160 × 120, and processes the resulting pixel stream using a hardware implementation of the Sobel operator.

A line-buffer-based architecture enables neighbourhood-based image processing without requiring storage of the entire image frame. The processed image is subsequently scaled for VGA display.

## Key Features

- Real-time image acquisition using the OV7670 camera.
- Hardware implementation of the Sobel edge detection operator.
- Streaming image-processing architecture.
- Line buffers for efficient pixel-neighbourhood generation.
- Spatial downsampling from 640 × 480 to 160 × 120.
- VGA output with pixel and line replication.
- Modular RTL implementation using Verilog HDL.

---

## System Architecture

```text
       OV7670 Camera
             |
             v
      Camera Interface
             |
             v
        Image Capture
             |
             v
        Downsampling
        640 × 480
             |
             v
         160 × 120
             |
             v
    Grayscale Processing
             |
             v
    Sobel Edge Detection
       (Line Buffers)
             |
             v
       VGA Controller
             |
             v
         VGA Display

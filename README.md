# DSP Course Project CA1 (MATLAB)

This repository contains implementations for key Digital Signal Processing (DSP) topics in MATLAB, including DTFT analysis, resampling, audio pattern detection with correlation, image interpolation, and frequency-domain image compression.

## Project Overview

The project is organized into 3 main parts:

1. Discrete-time signal analysis and resampling
- DTFT computation for multiple signals
- Compression (decimation) and expansion (zero insertion)
- Signal reconstruction using Ideal (sinc), Linear, and Cubic Spline methods
- RMSE-based reconstruction comparison

2. Audio pattern detection using correlation
- Cross-correlation between `California.wav` and `Arnold.wav`
- Estimating how many times the word "California" appears using peak detection

3. Image processing
- Manual `bilinear` and `bicubic` image resizing
- Frequency-domain image compression by thresholding small coefficients in FFT and DCT domains
- Reconstruction with IFFT/IDCT and quality evaluation via SSIM

## Repository Structure

```text
CA1/
+-- codes_and_outputs/
|   +-- DTFT.m
|   +-- compressor.m
|   +-- expander.m
|   +-- interpolate.m
|   +-- cubicSpline.m
|   +-- my_imresize.m
|   +-- main_interpolate.m
|   +-- hambastgi.m
|   +-- fftImageCal.m / ifftImageCal.m
|   +-- dctImageCal.m / idctImageCal.m
|   +-- imageCompress.m / ssimCal.m
|   +-- runProject.m
|   +-- findThreshold_compare.m
|   +-- output images/audio files
+-- Data/
+-- Report/
+-- CA1.pdf
```

## Requirements

- MATLAB (recommended: R2020b or newer)
- `Signal Processing Toolbox` (`xcorr`, `findpeaks`) for correlation tasks
- `Image Processing Toolbox` (`imresize`, `rgb2gray`, `imshow`) for image tasks

## Quick Start

From the project root:

```matlab
cd('codes_and_outputs')
```

### 1. Image interpolation and RMSE comparison

```matlab
main_interpolate
```

Generated outputs:
- `resizedImage_lin.jpg`
- `resizedImage_cub.jpg`
- `reconBilinear_lin.jpg`
- `reconBicubic_cub.jpg`

### 2. DTFT and resampling tasks

```matlab
inputforq1   % DTFT for x1..x4
Q1_2         % compression with M = 2, 5, 8
Q1_3         % expansion with L = 1, 2, 4
Q1_5         % reconstruction + RMSE comparison
```

### 3. Audio word occurrence detection

```matlab
hambastgi
```

`ambastgi.m` is a simpler variant of the same idea.

### 4. Frequency-domain image compression (FFT vs DCT)

```matlab
runProject('Flower.jpg', 20, 20)
```

- 2nd argument: FFT threshold
- 3rd argument: DCT threshold

To automatically search thresholds for a target SSIM:

```matlab
results = findThreshold_compare('Flower.jpg', 0.98);
```

## Key Scripts

- `codes_and_outputs/DTFT.m`: direct DTFT implementation over `[-pi, pi]`
- `codes_and_outputs/compressor.m`: decimation by factor `M`
- `codes_and_outputs/expander.m`: zero insertion by factor `L`
- `codes_and_outputs/my_imresize.m`: custom bilinear/bicubic resize
- `codes_and_outputs/R_func.m`: bicubic interpolation kernel
- `codes_and_outputs/fftImageCal.m`, `codes_and_outputs/ifftImageCal.m`: 2D FFT and inverse FFT (educational loop-based implementation)
- `codes_and_outputs/dctImageCal.m`, `codes_and_outputs/idctImageCal.m`: 2D DCT and inverse DCT
- `codes_and_outputs/imageCompress.m`: coefficient thresholding
- `codes_and_outputs/ssimCal.m`: custom SSIM computation

## Example Outputs

| Bilinear Resize | Bicubic Resize |
|---|---|
| ![Bilinear](codes_and_outputs/resizedImage_lin.jpg) | ![Bicubic](codes_and_outputs/resizedImage_cub.jpg) |

| Reconstructed (Bilinear) | Reconstructed (Bicubic) |
|---|---|
| ![Recon Bilinear](codes_and_outputs/reconBilinear_lin.jpg) | ![Recon Bicubic](codes_and_outputs/reconBicubic_cub.jpg) |

## Technical Notes

- Many transform routines (FFT/DCT) are implemented in an explicit, loop-based educational style to prioritize algorithm understanding over runtime performance.
- Some scripts assume input files (`Flower.jpg`, `Arnold.wav`, `California.wav`) are in the current working directory. Running from `codes_and_outputs` is recommended.
- `part2.m` is a combined file version of the image-compression functions. For maintainability, prefer the split files.

## Assignment and Report

- Assignment PDF: `CA1.pdf`
- Project report: `Report/report.pdf`

---

If this project helped you, consider giving the repository a star.

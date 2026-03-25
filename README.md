# Dynamic Noise Filtration (DNF) - Audio Signal Processing Project

## 📋 Project Overview

This project implements a **Dynamic Noise Filtration** system for audio signal processing using MATLAB. The system is designed to filter voice recordings by removing unwanted noise while preserving speech quality. The project includes both **FIR (Finite Impulse Response)** and **IIR (Infinite Impulse Response)** band-pass filters, with the capability to export filter coefficients for hardware implementation in FPGA systems using Quartus/Vivado.

## 🎯 Objectives

- Design and implement band-pass filters optimized for human speech (300-7000 Hz)
- Compare FIR and IIR filter performance for voice signal processing
- Remove noise from audio recordings while maintaining speech intelligibility
- Generate fixed-point filter coefficients for FPGA implementation
- Provide a complete MATLAB-based workflow from audio conversion to filtered output

## 📁 Project Structure

```
DNF/
├── conversion.m              # M4A to WAV audio format converter
├── Filtration.m             # Main filtering script (FIR & IIR filters)
├── coe_generater.m          # COE file generator for Vivado/Quartus
├── audio.m4a                # Input audio file (example)
├── converted_voice.wav      # Converted audio file (WAV format)
├── filtered_fir_voice.wav   # FIR filtered output
├── fir_coefficients.csv     # FIR coefficients in fixed-point format
├── fixed_fir_filter.coe     # COE file for FPGA implementation
├── iir_a.csv                # IIR denominator coefficients
├── iir_b.csv                # IIR numerator coefficients
└──untitled.png             # Project visualization
```

## 🔧 Core Components

### 1. **conversion.m** - Audio Format Converter
Converts M4A audio files to WAV format for processing in MATLAB.

**Features:**
- Automatic M4A to WAV conversion
- Stereo to mono conversion
- Audio normalization
- Error handling for unsupported formats

**Usage:**
```matlab
% Edit the input filename in the script
inputFile = 'audio.m4a';
outputFile = 'converted_voice.wav';
% Run the script
conversion
```

### 2. **Filtration.m** - Main Filtering Engine
The core script that performs noise filtration using either FIR or IIR filters.

**Filter Specifications:**
- **Sampling Frequency:** 16 kHz (optimized for voice)
- **FIR Filter Order:** 100 (provides sharp frequency response)
- **Pass-band:** 300-7000 Hz (human speech range)
- **FIR Design:** Hamming window method
- **IIR Design:** 6th-order Butterworth filter

**Signal Processing Pipeline:**
1. Load and preprocess voice recording
2. Convert to mono if stereo
3. Resample to 16 kHz if necessary
4. Normalize audio signal
5. Apply pre-emphasis filter (boost high frequencies)
6. User selects FIR or IIR filtering
7. Apply selected band-pass filter
8. Calculate removed noise
9. Post-processing (gain boost and normalization)
10. Export filtered audio and filter coefficients

**Features:**
- Interactive filter selection (FIR/IIR)
- Real-time visualization of original, filtered, and noise signals
- Automatic gain control and normalization
- Export coefficients in fixed-point format (Q1.14) for hardware implementation

**Usage:**
```matlab
Filtration
% When prompted, enter 'FIR' or 'IIR'
```

**Outputs:**
- Filtered audio file (WAV format)
- Three-panel plot showing:
  - Original voice signal
  - Filtered voice signal
  - Removed noise signal
- CSV files containing filter coefficients

### 3. **coe_generater.m** - FPGA Coefficient Generator
Generates Coefficient (COE) files for FPGA implementation in Xilinx Vivado or Intel Quartus.

**Features:**
- Converts floating-point coefficients to Q1.15 fixed-point format
- Generates Vivado-compatible .coe files
- Frequency response visualization using fvtool
- 16-bit signed integer representation [-32768, 32767]

**Fixed-Point Format:**
- **Q1.15:** 1 sign bit, 15 fractional bits
- **Scaling Factor:** 2^15 = 32768

**Usage:**
```matlab
coe_generater
% Output: fixed_fir_filter.coe
```

## 🚀 Quick Start Guide

### Prerequisites
- MATLAB (R2018b or later recommended)
- Signal Processing Toolbox
- Fixed-Point Designer Toolbox (for coefficient export)
- Audio System Toolbox (for audio file handling)

### Step-by-Step Workflow

1. **Convert Audio to WAV Format:**
   ```matlab
   % Place your M4A file in the project directory
   % Edit conversion.m to set your input filename
   conversion
   ```

2. **Filter the Audio:**
   ```matlab
   % Run the main filtration script
   Filtration
   % Choose 'FIR' or 'IIR' when prompted
   ```

3. **Generate FPGA Coefficients (Optional):**
   ```matlab
   % Generate COE file for hardware implementation
   coe_generater
   ```

## 📊 Filter Design Details

### FIR Band-Pass Filter
- **Method:** Window-based design using Hamming window
- **Order:** 100 taps
- **Advantages:**
  - Linear phase response (no phase distortion)
  - Inherently stable
  - Predictable behavior
- **Trade-offs:**
  - Higher computational complexity
  - More coefficients needed

### IIR Band-Pass Filter
- **Method:** Butterworth filter design
- **Order:** 6 (3rd-order band-pass = 6 poles)
- **Advantages:**
  - Lower order than equivalent FIR
  - Efficient implementation
  - Sharp cutoff characteristics
- **Trade-offs:**
  - Non-linear phase response
  - Potential stability issues if not designed carefully

### Pass-band Design Rationale
The 300-7000 Hz range is chosen because:
- **Fundamental frequency of human voice:** 85-255 Hz
- **Formants (speech information):** 300-3500 Hz
- **Consonants and clarity:** up to 7000 Hz
- Filters out low-frequency rumble (<300 Hz)
- Removes high-frequency hiss (>7000 Hz)

## 📈 Output Files Explained

| File | Description | Format |
|------|-------------|--------|
| `converted_voice.wav` | Input audio in WAV format | 16-bit PCM WAV |
| `filtered_fir_voice.wav` | FIR filtered output | 16-bit PCM WAV |
| `filtered_iir_voice.wav` | IIR filtered output | 16-bit PCM WAV |
| `fir_coefficients.csv` | FIR coefficients (fixed-point) | CSV (Q1.14 format) |
| `iir_b.csv` | IIR numerator coefficients | CSV (Q1.14 format) |
| `iir_a.csv` | IIR denominator coefficients | CSV (Q1.14 format) |
| `fixed_fir_filter.coe` | Vivado/Quartus coefficient file | COE (Q1.15 format) |

## 🖼️ Result Photos

### Filtering Visualization

The following figure shows the project result visualization generated during signal analysis:

![Dynamic Noise Filtration Result](untitled.png)

## 🔬 Signal Processing Techniques

### Pre-emphasis Filter
```matlab
pre_emphasis = [1 -0.97]
```
Boosts high frequencies to compensate for the natural spectral tilt of speech signals.

### Normalization
```matlab
signal = signal / max(abs(signal))
```
Prevents clipping and ensures consistent amplitude levels.

### Gain Control
```matlab
filtered_voice = 1.2 * filtered_voice
```
Applies a 20% gain boost to compensate for filter attenuation.

## 🎓 Educational Use

This project is part of a **Problem-Based Learning (PBL)** curriculum focused on:
- Digital Signal Processing fundamentals
- Filter design and implementation
- MATLAB programming for signal processing
- Hardware-software co-design for FPGA systems
- Real-world audio processing applications

## 📖 Documentation

For detailed information about:
- Project objectives and methodology
- FPGA implementation details
- Power analysis and resource utilization
- Complete design workflow

Please refer to this README and the MATLAB scripts in this repository.

## 🛠️ Hardware Implementation

The project includes support for FPGA implementation:
- **Target Platforms:** Xilinx Vivado, Intel Quartus
- **Filter Representation:** Fixed-point arithmetic (16-bit)
- **COE File Format:** Compatible with Xilinx IP cores
- **Application:** Real-time audio filtering on FPGA

### FPGA Design Workflow
1. Use MATLAB to design and test filters
2. Export coefficients using `coe_generater.m`
3. Import COE file into Vivado FIR Compiler IP
4. Synthesize and implement on FPGA
5. Real-time audio processing

## 📝 Notes

- The system is optimized for **voice recordings** (not music or other audio types)
- For best results, use clean voice recordings with moderate background noise
- FIR filter provides better phase response but requires more resources
- IIR filter is more efficient but may introduce phase distortion
- Adjust filter order and cutoff frequencies based on your specific requirements

## 🤝 Contributing

This is an educational project. Feel free to:
- Experiment with different filter designs
- Modify cutoff frequencies for different applications
- Test with various audio samples
- Optimize for specific FPGA targets

## 📄 License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## 🔗 Related Technologies

- MATLAB Signal Processing Toolbox
- Xilinx Vivado Design Suite
- Intel Quartus Prime
- Digital Filter Design
- FPGA-based Signal Processing

---

**Project Type:** Audio Signal Processing / Digital Filter Design  
**Platform:** MATLAB / FPGA  
**Application:** Voice Enhancement and Noise Reduction

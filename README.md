# 🛰️ Satellite Avionics: ADCS & TT&C System Design and MATLAB-Based Simulation

<div align="center">

### Design Study | Signal Processing | Satellite Communication | Antenna Analysis

![Domain](https://img.shields.io/badge/Domain-Satellite%20Avionics-blue?style=for-the-badge)
![Tool](https://img.shields.io/badge/Tool-MATLAB-orange?style=for-the-badge&logo=mathworks)
![Focus](https://img.shields.io/badge/Focus-ADCS%20%7C%20TT%26C-green?style=for-the-badge)
![Project](https://img.shields.io/badge/Project-Academic-purple?style=for-the-badge)

</div>


## 🌌 Project Overview

Satellite avionics is essential for maintaining spacecraft orientation, ensuring reliable communication, and supporting successful satellite operations.

This project explores two important satellite avionics subsystems through theoretical study, MATLAB-based signal processing, and digital communication simulation:

**1. Attitude Determination and Control System (ADCS)**

Study of satellite attitude determination principles, inertial measurement sensors, and IMU signal processing.

**2. Telemetry, Tracking and Command (TT&C)**

MATLAB simulation of a digital communication link involving Hamming channel coding, BPSK modulation, AWGN channel modelling, matched filtering, demodulation, decoding, and BER analysis.

The project also includes a study of parabolic reflector antennas and their importance in satellite communication.

## 🎯 Project Objectives

- Understand the architecture and working principles of satellite ADCS.
- Study inertial sensors and their applications in attitude determination.
- Analyse accelerometer and gyroscope measurements using MATLAB.
- Implement digital filtering and statistical analysis of IMU data.
- Understand satellite TT&C communication architecture.
- Implement Hamming (7,4) encoding and decoding.
- Simulate BPSK modulation and demodulation.
- Analyse communication performance under AWGN.
- Evaluate BER performance at different Eb/N₀ values.
- Study parabolic reflector antenna configurations and design parameters.

---

# 📡 PART A — ATTITUDE DETERMINATION AND CONTROL SYSTEM (ADCS)

## 1. Introduction to ADCS

The Attitude Determination and Control System determines the orientation of a satellite and controls its attitude according to mission requirements.

ADCS enables a satellite to:

- Maintain its desired orientation.
- Point communication antennas towards ground stations.
- Orient solar panels towards the Sun.
- Stabilise spacecraft motion.
- Support imaging and scientific observations.

## 2. ADCS Subsystem Study

The study covers important sensors and actuators used in satellite attitude determination and control.

| Component | Function |
|---|---|
| Gyroscope | Measures angular velocity |
| Accelerometer | Measures specific force |
| Magnetometer | Measures the local magnetic field |
| Sun Sensor | Determines the direction of the Sun |
| Star Tracker | Determines attitude using star observations |
| Reaction Wheels | Generate control torque through angular momentum exchange |
| Magnetorquers | Generate magnetic control torque |
| Thrusters | Provide control forces and torques |

## 3. Inertial Measurement Unit (IMU)

An Inertial Measurement Unit is an electronic sensing unit that measures motion using inertial sensors.

The IMU analysis focuses on:

- Three-axis accelerometer measurements.
- Three-axis gyroscope measurements.
- Sensor signal visualisation.
- Noise and measurement variations.
- Digital signal filtering.
- Statistical analysis.

## 4. MATLAB-Based IMU Signal Processing

MATLAB is used to import, process, analyse, and visualise IMU measurements.

### ADCS Processing Workflow

```text
        IMU Dataset (CSV)
                |
                v
      Data Import and Preprocessing
                |
                v
    Accelerometer and Gyroscope Data
                |
                v
       Raw Signal Visualisation
                |
                v
          Digital Filtering
                |
                v
     Filtered Signal Visualisation
                |
                v
       Statistical Analysis
                |
                v
       Mean and Standard Deviation
```

### IMU Signal Analysis

The MATLAB implementation includes:

- CSV dataset loading.
- Sensor data extraction.
- Raw accelerometer and gyroscope plotting.
- Moving-average filtering.
- Raw versus filtered signal comparison.
- Mean and standard deviation calculations.
- Visualisation of sensor measurements against sample index or time, where available.

### IMU Results

![IMU Signal Processing Results](images/imu-results.png)

*Insert the MATLAB figure comparing raw and filtered accelerometer and gyroscope signals.*

**Dataset limitation:** The dataset used in this study is a human-motion IMU dataset. It demonstrates inertial sensor data processing techniques but does not represent actual spacecraft flight data or validate an operational satellite ADCS.

---

# 📶 PART B — TELEMETRY, TRACKING AND COMMAND (TT&C)

## 1. Introduction

Telemetry, Tracking and Command is an essential satellite communication subsystem that enables information exchange between a spacecraft and a ground station.

It consists of three major functions:

- **Telemetry:** Transmission of satellite health and operational information to the ground station.
- **Tracking:** Monitoring the satellite's position and movement.
- **Command:** Transmission of instructions from the ground station to the satellite.

This project implements a MATLAB-based digital communication link simulation.

## 2. Communication System Architecture

The simulated communication chain consists of the following stages:

![TT&C Communication Block Diagram](images/ttc-block-diagram.png)

```text
Random Information Bits
          |
          v
    Hamming Encoder
          |
          v
     BPSK Modulator
          |
          v
      Pulse Shaping
          |
          v
       AWGN Channel
          |
          v
     Matched Filter
          |
          v
     Symbol Sampling
          |
          v
    BPSK Demodulator
          |
          v
    Hamming Decoder
          |
          v
     Recovered Data
          |
          v
      BER Analysis
```

## 3. Techniques Implemented

### A. Hamming (7,4) Channel Coding

Hamming (7,4) coding converts every four information bits into a seven-bit codeword by adding redundant bits.

**Key features:**

- Error detection.
- Single-bit error correction.
- Improved transmission reliability.
- MATLAB-based encoding and decoding.

### B. BPSK Modulation

Binary Phase Shift Keying is a digital modulation technique that represents binary information using two different carrier phases.

The simulation uses the following mapping:

| Binary Input | BPSK Symbol |
|---|---|
| 0 | +1 |
| 1 | -1 |

### C. AWGN Channel

An Additive White Gaussian Noise channel models the effect of noise on the transmitted signal.

The simulation evaluates communication performance at different values of Eb/N₀.

### D. Matched Filtering

A matched filter is implemented at the receiver using the time-reversed transmit pulse.

Its purpose is to maximise the signal-to-noise ratio at the sampling instant under the assumed AWGN model.

### E. Demodulation and Decoding

The receiver performs:

- Matched filtering.
- Symbol sampling.
- BPSK demodulation.
- Hamming decoding.
- Comparison of transmitted and recovered information bits.

## 4. Bit Error Rate (BER) Analysis

Bit Error Rate measures the proportion of incorrectly received information bits.

\[
BER = \frac{\text{Number of Bit Errors}}{\text{Total Number of Transmitted Bits}}
\]

The MATLAB implementation evaluates BER at multiple Eb/N₀ values.

### BER Performance

![BER Performance Curve](images/ber-curve.png)

*Insert the actual MATLAB BER versus Eb/N₀ plot generated by the simulation.*

**Performance observation:** As Eb/N₀ increases, the effect of channel noise generally decreases, resulting in a lower BER.

---

# 📡 PARABOLIC REFLECTOR ANTENNA STUDY

Parabolic reflector antennas are widely used in satellite communication because of their high gain and directional radiation characteristics.

## 1. Antenna Configurations Studied

### Prime-Focus Antenna

The feed antenna is positioned at the focal point of the parabolic reflector.

### Offset-Fed Antenna

The feed is positioned away from the main aperture axis, reducing blockage by the feed assembly.

### Cassegrain Antenna

Uses a main parabolic reflector and a secondary hyperbolic reflector to redirect energy towards the feed.

### Gregorian Antenna

Uses a main parabolic reflector and a secondary ellipsoidal reflector.

### Antenna Configuration Illustrations

![Parabolic Reflector Antenna Configurations](images/parabolic-antennas.png)

*Insert the antenna illustrations showing prime-focus, offset-fed, Cassegrain, and Gregorian configurations.*

## 2. Important Antenna Design Parameters

| Parameter | Description |
|---|---|
| Operating Frequency | Frequency at which the antenna operates |
| Wavelength | Wavelength corresponding to operating frequency |
| Reflector Diameter | Physical diameter of the reflector |
| Focal Length | Distance between the vertex and focal point |
| F/D Ratio | Ratio of focal length to reflector diameter |
| Aperture Efficiency | Efficiency of the antenna aperture |
| Antenna Gain | Ability to concentrate radiated energy |
| Beamwidth | Angular width of the main radiation beam |

The study also covers antenna working principles, construction, applications, advantages, and limitations.

---

# 🛠️ TOOLS AND TECHNOLOGIES

| Technology | Application |
|---|---|
| MATLAB | Signal processing and communication simulation |
| MATLAB Tables | Dataset handling and statistical analysis |
| MATLAB Plotting | IMU and BER visualisation |
| CSV Dataset | IMU sensor data |
| GitHub | Project version control and documentation |

---

# 📂 PROJECT STRUCTURE

```text
Satellite-Avionics-ADCS-TT-C/
│
├── Part_A_ADCS/
│   ├── ADCS_Project.m
│   ├── IMU_Dataset.csv
│   ├── Results_and_Plots/
│   └── Part_A_References.pdf
│
├── Part_B_TT&C/
│   ├── PartB_Satellite_Communication.m
│   ├── MATLAB_Results/
│   ├── Antenna_Figures/
│   └── Part_B_References.pdf
│
├── Supporting_Documents/
│   ├── Research_Paper.pdf
│   └── ADCS_Textbook_Chapter.pdf
│
├── images/
│   ├── satellite-banner.png
│   ├── adcs-workflow.png
│   ├── imu-results.png
│   ├── ttc-block-diagram.png
│   ├── ber-curve.png
│   └── parabolic-antennas.png
│
├── Final_Report.pdf
└── README.md
```

*This is the intended folder structure. Adjust the filenames and folders to match the files actually uploaded.*

---

# 🚀 HOW TO RUN THE PROJECT

## Requirements

- MATLAB installed on your computer.
- IMU dataset in CSV format for Part A.
- MATLAB scripts included in the repository.

## Part A — ADCS

1. Download or clone this repository.
2. Open MATLAB.
3. Navigate to the `Part_A_ADCS` folder.
4. Ensure the IMU dataset is available at the expected location.
5. Open `ADCS_Project.m`.
6. Run the script.
7. Observe the generated plots and statistical results.

## Part B — TT&C

1. Open MATLAB.
2. Navigate to the `Part_B_TT&C` folder.
3. Open `PartB_Satellite_Communication.m`.
4. Run the MATLAB script.
5. Observe the communication simulation outputs.
6. Examine the BER results and generated figures.

---

# 📊 PROJECT OUTCOMES

### ADCS Outcomes

- Understanding of satellite attitude determination and control.
- Study of inertial sensor operation.
- IMU dataset processing and visualisation.
- Comparison of raw and filtered signals.
- Statistical analysis of sensor measurements.

### TT&C Outcomes

- Digital communication system implementation.
- Hamming (7,4) encoding and decoding.
- BPSK modulation and demodulation.
- AWGN channel simulation.
- Matched filtering.
- BER performance evaluation across different Eb/N₀ values.

### Antenna Study Outcomes

- Understanding of parabolic reflector configurations.
- Study of antenna geometry and feed arrangements.
- Understanding of important antenna design parameters.

---

# 🔮 FUTURE SCOPE

The project can be extended through:

- Sensor fusion using complementary or Kalman filters.
- Quaternion-based satellite attitude estimation.
- Satellite attitude dynamics simulation.
- Closed-loop attitude control algorithms.
- More realistic satellite communication channel modelling.
- Coded versus uncoded communication performance comparison.
- QPSK and higher-order modulation techniques.
- Satellite-ground link budget analysis.
- Antenna radiation pattern and gain simulation.
- Integration of ADCS and TT&C into a unified satellite avionics simulation.

---

# 📚 REFERENCES

The project is supported by the assigned research paper, ADCS textbook material, and technical references used during the study.

- Assigned research paper on the development of an Attitude Determination and Control System for a microsatellite.
- ADCS textbook chapter: Attitude Determination and Control Systems.
- [MATLAB Documentation](https://www.mathworks.com/help/matlab/)
- [MATLAB Signal Processing Documentation](https://www.mathworks.com/help/signal/)

*Refer to the project report and supporting reference documents for complete bibliographic details.*

---

# 👩‍💻 PROJECT INFORMATION

| Detail | Information |
|---|---|
| Project | Satellite Avionics — ADCS & TT&C |
| Domain | Satellite Avionics |
| Tools | MATLAB |
| Programming | MATLAB |
| Project Type | Academic Engineering Project |
| Department | Electronics and Telecommunication Engineering |
| Institution | MKSSS's Cummins College of Engineering for Women, Pune |

---

<div align="center">

### 🚀 Exploring Satellite Avionics Through Engineering, Simulation and Research

**Learning • Designing • Simulating • Innovating**

</div>

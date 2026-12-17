# 🛰️ Satellite Avionics: ADCS & TT&C System Design and MATLAB-Based Simulation

\<p align="center">   \<strong>Design Study, Signal Processing, Satellite Communication and Antenna Analysis\</strong> \</p>

\<p align="center">   \<img src="[https://img.shields.io/badge/Domain-Satellite%20Avionics-blue?style=for-the-badge](https://img.shields.io/badge/Domain-Satellite%20Avionics-blue?style=for-the-badge)" />   \<img src="[https://img.shields.io/badge/Tool-MATLAB-orange?style=for-the-badge&logo=mathworks](https://img.shields.io/badge/Tool-MATLAB-orange?style=for-the-badge\&logo=mathworks)" />   \<img src="[https://img.shields.io/badge/Focus-ADCS%20%7C%20TT%26C-green?style=for-the-badge](https://img.shields.io/badge/Focus-ADCS%20%7C%20TT%26C-green?style=for-the-badge)" />   \<img src="[https://img.shields.io/badge/Project-Academic-purple?style=for-the-badge](https://img.shields.io/badge/Project-Academic-purple?style=for-the-badge)" /> \</p>

---

## 🌌 Project Overview

Satellite Avionics plays a critical role in ensuring that a spacecraft maintains its desired orientation, communicates reliably with ground stations, and performs its mission effectively.

This project presents a study and MATLAB-based simulation of two important satellite avionics subsystems:

1. **Attitude Determination and Control System (ADCS)** – Study of satellite attitude determination principles, inertial measurement sensors, and IMU signal processing.
2. **Telemetry, Tracking and Command (TT&C)** – Simulation of a digital satellite communication link, including channel coding, BPSK modulation, transmission through an AWGN channel, demodulation, decoding, and Bit Error Rate (BER) analysis.

The project also explores parabolic reflector antenna configurations and their role in satellite communication.

The objective is to connect theoretical concepts with practical MATLAB implementation and understand the engineering principles behind satellite avionics.

## 🎯 Project Objectives

- Understand the architecture and working principles of satellite ADCS.
- Study inertial sensors and their applications in attitude determination.
- Process and analyse accelerometer and gyroscope measurements using MATLAB.
- Implement signal filtering and statistical analysis of IMU data.
- Understand the satellite TT&C communication architecture.
- Implement Hamming channel coding and decoding.
- Simulate BPSK modulation and demodulation.
- Analyse communication performance under Additive White Gaussian Noise (AWGN).
- Evaluate system performance using BER versus Eb/N₀.
- Study parabolic reflector antenna types, construction, and design parameters.

---

# 📡 PART A — Attitude Determination and Control System (ADCS)

## 1. Introduction to ADCS

The Attitude Determination and Control System is responsible for determining a satellite's orientation in space and maintaining or changing that orientation according to mission requirements.

ADCS helps a satellite:

- Maintain its desired orientation.
- Point antennas towards ground stations.
- Orient solar panels towards the Sun.
- Stabilise spacecraft motion.
- Support accurate imaging and scientific observations.

### 2. ADCS Subsystem Study

The study covers the following major components:

| Component       | Function                                                  |
| --------------- | --------------------------------------------------------- |
| Gyroscope       | Measures angular velocity                                 |
| Accelerometer   | Measures specific force and acceleration                  |
| Magnetometer    | Measures the local magnetic field                         |
| Sun Sensor      | Determines the direction of the Sun                       |
| Star Tracker    | Determines attitude using observed stars                  |
| Reaction Wheels | Generate control torque through angular momentum exchange |
| Magnetorquers   | Generate magnetic control torque                          |
| Thrusters       | Provide control forces and torques                        |

## 3. Inertial Measurement Unit (IMU)

An IMU is an electronic sensing unit that measures motion using inertial sensors.

The IMU analysis focuses on:

- Accelerometer measurements along three axes.
- Gyroscope measurements along three axes.
- Sensor signal visualisation.
- Noise and measurement variations.
- Digital filtering.
- Statistical analysis.

### 4. MATLAB-Based IMU Signal Processing

MATLAB is used to read and process IMU measurement data.

**Implementation workflow:**

```text
IMU Dataset (CSV)
       |
       v
Data Import and Preprocessing
       |
       v
Accelerometer and Gyroscope Extraction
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

### 5. Signal Processing Techniques

The MATLAB implementation includes:

- CSV data loading and preprocessing.
- Accelerometer and gyroscope signal extraction.
- Raw sensor signal plotting.
- Moving-average filtering for signal smoothing.
- Comparison of raw and filtered measurements.
- Mean and standard deviation calculations.
- Visualisation of sensor behaviour over time or sample index.

**Note:** The IMU dataset used in this study is a human-motion dataset. It is used to demonstrate inertial sensor data processing techniques and does not represent actual spacecraft flight data or validate an operational satellite ADCS.

---

# 📶 PART B — Telemetry, Tracking and Command (TT&C)

## 1. Introduction

TT&C is an essential satellite communication subsystem that enables communication between a spacecraft and a ground station.

It supports:

- **Telemetry:** Transmission of satellite health and operational information to the ground station.
- **Tracking:** Determination and monitoring of satellite position and movement.
- **Command:** Transmission of instructions from the ground station to the satellite.

This part focuses on a MATLAB-based digital communication link simulation.

## 2. Communication System Architecture

The simulated communication chain consists of:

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
   BER Calculation
```

## 3. Techniques Implemented

### A. Hamming (7,4) Channel Coding

Hamming (7,4) coding converts every 4 information bits into a 7-bit codeword by adding redundancy.

**Key features:**

- Error detection and single-bit error correction.
- Improved reliability of transmitted information.
- Encoder and decoder implementation in MATLAB.

### B. BPSK Modulation

Binary Phase Shift Keying (BPSK) is a digital modulation technique that represents binary information using two different carrier phases.

The implementation uses the mapping:

| Binary Input | BPSK Symbol |
| ------------ | ----------- |
| 0            | +1          |
| 1            | -1          |

### C. AWGN Channel

An Additive White Gaussian Noise channel is used to model noise affecting the transmitted signal.

The simulation studies communication performance at different values of (E_b/N_0).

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

BER is the ratio of incorrectly received information bits to the total number of transmitted information bits.

[
BER = \frac{\text{Number of Bit Errors}}{\text{Total Transmitted Bits}}
]

The simulation evaluates BER at multiple (E_b/N_0) values.

**Expected performance trend:** As (E_b/N_0) increases, the effect of channel noise generally decreases, resulting in a lower BER.

The MATLAB implementation also generates BER analysis data and plots for performance evaluation.

---

# 📡 PARABOLIC REFLECTOR ANTENNA STUDY

Parabolic reflector antennas are widely used in satellite communication because of their high gain and directional radiation characteristics.

## Antenna Configurations Studied

### 1. Prime-Focus Antenna

The feed antenna is positioned at the focal point of the parabolic reflector.

### 2. Offset-Fed Antenna

The feed is positioned away from the main aperture axis, reducing blockage by the feed assembly.

### 3. Cassegrain Antenna

Uses a main parabolic reflector and a secondary hyperbolic reflector to redirect energy towards the feed.

### 4. Gregorian Antenna

Uses a main parabolic reflector and a secondary ellipsoidal reflector.

## Important Design Parameters

| Parameter           | Description                                         |
| ------------------- | --------------------------------------------------- |
| Operating Frequency | Frequency at which the antenna operates             |
| Wavelength          | Wavelength corresponding to the operating frequency |
| Reflector Diameter  | Physical diameter of the reflector                  |
| Focal Length        | Distance between the vertex and focal point         |
| F/D Ratio           | Ratio of focal length to reflector diameter         |
| Aperture Efficiency | Efficiency of the antenna aperture                  |
| Antenna Gain        | Ability to concentrate radiated energy              |
| Beamwidth           | Angular width of the main radiation beam            |

The study also considers antenna applications, advantages, limitations, and their importance in satellite communication systems.

---

# 🛠️ Tools and Technologies

| Technology      | Application                                    |
| --------------- | ---------------------------------------------- |
| MATLAB          | Signal processing and communication simulation |
| MATLAB Tables   | Dataset handling and statistical analysis      |
| MATLAB Plotting | Signal and BER visualisation                   |
| CSV Dataset     | IMU sensor data                                |
| GitHub          | Version control and project documentation      |

## 📂 Project Structure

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
├── Final_Report.pdf
│
└── README.md
```

*The folder structure above represents the intended organisation. Adjust the filenames to match the files actually uploaded to this repository.*

---

# 🚀 How to Run the Project

## Requirements

- MATLAB installed on your computer.
- IMU dataset in CSV format for Part A.
- MATLAB scripts included in the repository.

## Part A — ADCS

1. Clone or download this repository.
2. Open MATLAB.
3. Navigate to the `Part_A_ADCS` folder.
4. Ensure the IMU dataset is available in the expected location.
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

# 📊 Project Outcomes

The project demonstrates the practical application of satellite avionics concepts through MATLAB-based analysis and simulation.

**ADCS outcomes:**

- Understanding of satellite attitude determination and control.
- Study of inertial sensor operation.
- IMU dataset processing and visualisation.
- Comparison of raw and filtered signals.
- Statistical analysis of sensor measurements.

**TT&C outcomes:**

- Implementation of a digital communication chain.
- Hamming (7,4) encoding and decoding.
- BPSK modulation and demodulation.
- AWGN channel simulation.
- Matched filtering.
- BER performance evaluation over different (E_b/N_0) values.

**Antenna study outcomes:**

- Understanding of parabolic reflector antenna configurations.
- Study of antenna geometry and feed arrangements.
- Understanding of important antenna design parameters.

---

# 🔮 Future Scope

The project can be extended through:

- Implementation of sensor fusion using complementary or Kalman filters.
- Quaternion-based satellite attitude estimation.
- Simulation of satellite attitude dynamics.
- Development of closed-loop attitude control algorithms.
- Modelling of realistic satellite communication channels.
- Comparison of coded and uncoded communication performance.
- Implementation of QPSK and higher-order modulation schemes.
- Link budget analysis for satellite-ground communication.
- Antenna radiation pattern and gain simulation.
- Integration of ADCS and TT&C into a unified satellite avionics simulation.

---

# 📚 References

The project is supported by the assigned research paper, ADCS textbook material, and technical references used during the study.

- Assigned research paper on the development of an Attitude Determination and Control System for a microsatellite.
- ADCS textbook chapter: Attitude Determination and Control Systems.
- MATLAB documentation: [https://www.mathworks.com/help/matlab/](https://www.mathworks.com/help/matlab/)
- MATLAB Signal Processing documentation: [https://www.mathworks.com/help/signal/](https://www.mathworks.com/help/signal/)
- Digital communication and channel coding concepts from standard communication systems references.

*Refer to the project report and supporting reference documents for the complete bibliographic details.*

---

# 👩‍💻 Project Information

**Project Title:** Design Study and MATLAB-Based Simulation of Satellite Avionics Systems: ADCS and TT&C

**Domain:** Satellite Avionics | Embedded Systems | Digital Communication | Signal Processing

**Platform:** MATLAB

**Project Type:** Academic Engineering Project

**Department:** Electronics and Telecommunication Engineering

**Institution:** MKSSS's Cummins College of Engineering for Women, Pune

---

\<p align="center">   \<strong>Exploring Satellite Avionics Through Engineering, Simulation and Research 🚀\</strong> \</p>

\<p align="center">   \<em>Learning. Designing. Simulating. Innovating.\</em> \</p>

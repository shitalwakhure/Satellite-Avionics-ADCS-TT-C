# Satellite Avionics: ADCS and TT&C – MATLAB Study

Academic project (2026–2027) by **Shital Shankar Wakhure**, Department of Electronics and Telecommunication Engineering, MKSSS's Cummins College of Engineering for Women, Pune.

The project has two parts:

- **Part A – ADCS:** study of satellite Attitude Determination and Control Systems, and MATLAB analysis of IMU (accelerometer and gyroscope) data.
- **Part B – TT&C:** MATLAB simulation of a satellite digital communication link (Hamming coding, BPSK, AWGN channel, matched filter) and a design study of parabolic reflector antennas.

The full write-ups are the Word reports in this repository (see [Reports](#reports)).

---

## Part A – ADCS

### What was done
- Reading report on *Developments of Attitude Determination and Control System of Microsats: A Survey* (He, Ma, Guo and Sheng, 2019) and on the SMAD chapter "Attitude Determination and Control".
- Study of IMU, star tracker, Sun sensor and magnetometer, and of reaction wheels, magnetorquers, control moment gyroscopes and thrusters.
- MATLAB analysis of the public **Run-or-Walk** IMU dataset: 88,588 samples × 11 columns, one wearer, about 5 Hz, no missing values.

### MATLAB scripts (`Part_A_ADCS/Part_A_ADCS_MATLAB_Code/`)

| Script | What it does |
|---|---|
| `ADCS_Project.m` | Six steps: dataset inspection, detailed statistics, raw signal plots, activity/wrist statistics, 3-sample moving-average filter, filter performance. |
| `ADCS_Mean_Std_Plot.m` | Reads the CSV, plots all six axes, draws the **mean and ±1 standard deviation** on each plot and saves the figure as a PNG. Edit only its configuration section to test another CSV. |

### Results
Overall standard deviations of the raw data: accelerometer X/Y/Z = 1.0093 / 0.6585 / 0.4868, gyroscope X/Y/Z = 1.2534 / 1.1987 / 1.9144.

A 3-sample moving average reduced the standard deviation by 24.45–35.33 % (accelerometer) and 51.35–56.25 % (gyroscope).

| Raw accelerometer | Raw gyroscope |
|---|---|
| ![Raw accelerometer](Satellite_Avionics_Project_2026/Satellite_Avionics_ADCS_TT%26C_Shital_Wakhure/Part_A_ADCS/Part_A_ADCS_MATLAB_Plots/Raw_Accelerometer_Data.png) | ![Raw gyroscope](Satellite_Avionics_Project_2026/Satellite_Avionics_ADCS_TT%26C_Shital_Wakhure/Part_A_ADCS/Part_A_ADCS_MATLAB_Plots/Raw_Gyroscope_Data.png) |

![Standard deviation before and after filtering](Satellite_Avionics_Project_2026/Satellite_Avionics_ADCS_TT%26C_Shital_Wakhure/Part_A_ADCS/Part_A_ADCS_MATLAB_Plots/IMU_Signal_Variation_Before_and_After_Filtering.png)

### Limitations
- The data are **human wrist motion**, not satellite flight data. The work demonstrates a processing method and does not measure spacecraft attitude accuracy.
- Sensor units and calibration are not stated in the dataset.
- At about 5 Hz a 3-sample average also attenuates real movement, so the standard-deviation reduction is not proof of noise removal.

---

## Part B – TT&C

### Simulated link
`Random bits → Hamming (7,4) encoder → BPSK → rectangular pulse shaping → AWGN channel → matched filter → symbol sampling → BPSK demodulation → Hamming decoder → BER`

Main run: 400 information bits at Eb/N0 = 6 dB, 8 samples per symbol, hard-decision syndrome decoding. BER sweep: 0–12 dB in 2 dB steps, 40,000 bits per point.

### MATLAB script (`Part_B_TT&C/PartB_MATLAB_code/ADCSB_Project.m`)
One script containing the full transmitter, channel and receiver, the BER sweep, and the local functions `hammingEncode` and `hammingDecode`. It saves its figures, a results table (`BER_Results.csv`) and the simulation variables to a `PartB_Results` folder. The script computes the *simulated* BER only; the theoretical values in the table below come from the formula in Section 3.4 of the Part B report.

### Results

| Eb/N0 (dB) | Bit errors | Simulated BER | Theoretical BER |
|---|---|---|---|
| 0 | 4742 | 1.19e-01 | 1.19e-01 |
| 2 | 2234 | 5.59e-02 | 5.50e-02 |
| 4 | 591 | 1.48e-02 | 1.60e-02 |
| 6 | 124 | 3.10e-03 | 2.32e-03 |
| 8 | 9 | 2.25e-04 | 1.17e-04 |
| 10 | 0 | 0 observed | about 1e-06 |
| 12 | 0 | 0 observed | about 1e-09 |

BER falls as Eb/N0 rises and follows the theoretical trend, closely at 0–2 dB. Differences grow where few errors are counted (only 9 errors at 8 dB).

![BER versus Eb/N0](Satellite_Avionics_Project_2026/Satellite_Avionics_ADCS_TT%26C_Shital_Wakhure/Part_B_TT%26C/PartB_MATLAB_Plots/09_BER_Performance.png)

> The plots in `PartB_MATLAB_Plots/` were produced by running this script in **GNU Octave**. MATLAB generates different random numbers, so its results will differ slightly.

### Parabolic reflector antenna study
The report covers the overview and working principle, construction, the four types (prime focus, offset fed, Cassegrain, Gregorian) and the design parameters. Figures are in `Part_B_TT&C/Antenna_Figures/`.

Worked design: 1.2 m dish, 12 GHz (Ku band), F/D = 0.4, aperture efficiency 0.60, rms surface error 0.5 mm.
Wavelength 0.02498 m, focal length 0.48 m, gain 41.36 dBi, half-power beamwidth about 1.46°, surface-error loss 0.27 dB, net gain about 41.08 dBi. These are analytical estimates, not measured or electromagnetically simulated values.

### Limitations
AWGN channel only (no path loss, rain attenuation, Doppler, phase noise or interference), ideal synchronisation, hard-decision decoding of a short code.

---

## How to run

Requirements: MATLAB R2018b or later (the plot script uses `yline`).

**Part A**
1. Clone or download this repository.
2. Open `Part_A_ADCS/Part_A_ADCS_MATLAB_Code/ADCS_Mean_Std_Plot.m` and run it. The dataset is already in `Part_A_ADCS_CSV_Results/dataset.csv`.
3. For the full analysis, run `ADCS_Project.m` and select `dataset.csv` when asked.

**Part B**
1. In MATLAB, go to the `Part_B_TT&C` folder.
2. Run `PartB_MATLAB_code/ADCSB_Project.m`.
3. Figures and `BER_Results.csv` are saved in a `PartB_Results` folder.

---

## Repository structure

```text
Satellite-Avionics-ADCS-TT-C/
├── README.md
└── Satellite_Avionics_Project_2026/
    ├── ADCS_Combined_Report_Part_A_and_B.docx
    └── Satellite_Avionics_ADCS_TT&C_Shital_Wakhure/
        ├── Part_A_ADCS/
        │   ├── ADCS_Part_A_Report.docx
        │   ├── Part_A_ADCS_MATLAB_Code/      (ADCS_Project.m, ADCS_Mean_Std_Plot.m)
        │   ├── Part_A_ADCS_MATLAB_Plots/
        │   └── Part_A_ADCS_CSV_Results/      (dataset.csv, statistics and filtered data)
        ├── Part_B_TT&C/
        │   ├── ADCS_Part_B_Final_Report.docx
        │   ├── PartB_MATLAB_code/            (ADCSB_Project.m)
        │   ├── PartB_MATLAB_Plots/
        │   └── Antenna_Figures/
        └── Supporting_Documents/             (microsat ADCS survey paper)
```

## Reports
- [Combined report (Part A and Part B)](Satellite_Avionics_Project_2026/ADCS_Combined_Report_Part_A_and_B.docx)
- [Part A report](Satellite_Avionics_Project_2026/Satellite_Avionics_ADCS_TT%26C_Shital_Wakhure/Part_A_ADCS/ADCS_Part_A_Report.docx)
- [Part B report](Satellite_Avionics_Project_2026/Satellite_Avionics_ADCS_TT%26C_Shital_Wakhure/Part_B_TT%26C/ADCS_Part_B_Final_Report.docx)

## Dataset
V. Malyi, "Run or Walk" dataset, Kaggle: https://www.kaggle.com/datasets/vmalyi/run-or-walk

## Main references
1. J. R. Wertz and W. J. Larson, Eds., *Space Mission Analysis and Design*, 3rd ed., Microcosm Press, 1999, ch. 11.1.
2. L. He, W. Ma, P. Guo and T. Sheng, "Developments of attitude determination and control system of microsats: A survey," *Proc. IMechE Part I*, 2019.
3. F. L. Markley and J. L. Crassidis, *Fundamentals of Spacecraft Attitude Determination and Control*, Springer, 2014.
4. J. G. Proakis and M. Salehi, *Digital Communications*, 5th ed., McGraw-Hill, 2008.
5. T. Pratt, C. Bostian and J. Allnutt, *Satellite Communications*, 2nd ed., Wiley, 2003.
6. C. A. Balanis, *Antenna Theory: Analysis and Design*, 4th ed., Wiley, 2016.

# Three-Phase Distribution Transformer Analysis: Neutral Shift & Third-Harmonic Mitigation

[![MATLAB](https://img.shields.io/badge/MATLAB-R2022b%2B-0076A8?logo=mathworks&logoColor=white)](https://www.mathworks.com/)
[![Simulink](https://img.shields.io/badge/Simulink-Simscape%20Electrical-orange)](https://www.mathworks.com/products/simscape-electrical.html)
[![Standards](https://img.shields.io/badge/Standards-IEEE%20519--2022%20%7C%20EN%2050160-green)](#quantitative-results)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)

> **EEE 3003 – Electromechanical Energy Conversion Design Project**  
> **Department of Electrical and Electronics Engineering, Muğla Sıtkı Koçman University**  
> **Author:** Bahadır Arda Üzel

---

## Overview

This repository contains a nonlinear MATLAB/Simulink electromagnetic simulation study analyzing **unbalanced load-induced neutral displacement (neutral shift)** and **core-saturation third-harmonic distortion** in three-phase distribution transformer banks.

Unlike simplified linear equivalent-circuit models, this project models independent phase-limb magnetic saturation using individual nonlinear `Saturable Transformer` blocks (`Specialized Power Systems`) and compares two winding topologies under identical unbalanced RLC loading:

1. **Case 1 – Ungrounded Wye–Wye (`trafo_analiz_yy.slx`):** Demonstrates severe floating-neutral voltage asymmetry, destructive phase overvoltages, and non-compliant Total Harmonic Distortion ($\text{THD}_V > 5\%$).
2. **Case 2 – Delta–Grounded Wye (`trafo_analiz_DeltaYg.slx`):** Demonstrates architectural mitigation by providing a closed zero-sequence circulating path in the primary delta ($\Delta$) loop and a solidly grounded secondary neutral ($Y_g$).

---

## Quantitative Results

Both topologies were evaluated in the time domain, frequency domain (`powergui` FFT Analysis over a 2-cycle steady-state window starting at $t = 0.10\text{ s}$), and via a real-time true-RMS Simulink Dashboard.

| Performance Metric | Case 1: Ungrounded $Y\text{-}Y$ | Case 2: $\Delta\text{-}Y_g$ | Engineering Impact |
| :--- | :---: | :---: | :--- |
| **Phase A Fundamental Peak ($V_1$)** | $171.9\text{ V}$ ($121.7\text{ V}_{\text{rms}}$) | $320.7\text{ V}$ ($226.8\text{ V}_{\text{rms}}$) | **$+86.56\%$** voltage recovery |
| **Phases B & C Voltage** | $\approx 425\text{ V}_{\text{pk}}$ ($291.1\text{--}304.7\text{ V}_{\text{rms}}$) | $\approx 325\text{ V}_{\text{pk}}$ ($229.8\text{ V}_{\text{rms}}$) | Eliminates $+30.7\%$ overvoltage |
| **EN 50160 Compliance ($\pm 10\%$)** | ❌ Failed ($-47.1\%$ to $+30.7\%$) | ✅ Compliant ($< 1.4\%$ drop) | Neutral shift eliminated |
| **Voltage THD ($\text{THD}_V$)** | **$5.01\%$** (❌ IEEE 519 Violation) | **$0.00\%$** (✅ Compliant) | **$-5.01$ percentage points** |
| **3rd Harmonic ($150\text{ Hz}$)** | $3.71\%$ of $V_1$ | $0.00\%$ of $V_1$ | Trapped inside primary $\Delta$ loop |
| **5th Harmonic ($250\text{ Hz}$)** | $3.25\%$ of $V_1$ | $0.00\%$ of $V_1$ | Core flux kept in linear region |

---

## Visual Showcase

### Real-Time RMS Dashboard Comparison
| Case 1: Ungrounded $Y\text{-}Y$ (Fault State) | Case 2: $\Delta\text{-}Y_g$ (Mitigated State) |
| :---: | :---: |
| ![Y-Y Dashboard](assets/dashboard_yy.png) | ![Delta-Yg Dashboard](assets/dashboard_deltayg.png) |

### Frequency-Domain FFT Harmonic Spectra
| Case 1: Ungrounded $Y\text{-}Y$ ($\text{THD} = 5.01\%$) | Case 2: $\Delta\text{-}Y_g$ ($\text{THD} = 0.00\%$) |
| :---: | :---: |
| ![Y-Y FFT](assets/fft_yy.png) | ![Delta-Yg FFT](assets/fft_deltayg.png) |

---

## Requirements & Compatibility

* **MATLAB / Simulink:** Developed in **R2022b** (forward-compatible with R2023a and newer releases).
* **Required Toolbox:** `Simscape Electrical` (Specialized Power Systems).
* **Solver Configuration:** Discrete Tustin/Backward Euler (TBE), fixed sample time $T_s = 50\,\mu\text{s}$.

---

## License

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

This project is licensed under the MIT License — see the [LICENSE](LICENSE) file for details.

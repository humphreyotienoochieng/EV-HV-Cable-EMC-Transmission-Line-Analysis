# EV HV Cable EMC – Transmission Line and Snubber Analysis

## Overview
This project investigates transmission-line effects in high-voltage (HV) battery cables of electric vehicles when excited by fast inverter switching edges.

The study demonstrates:
- Why HV cables exhibit ringing behavior
- How impedance mismatch generates reflections
- How ringing frequency relates to cable delay (2·td)
- How an RC snubber reduces reflections in the 1–30 MHz EMC band

## Tools Used
- LTspice (Transient + S11 simulation)
- MATLAB (Automated reflection coefficient analysis and snubber optimization)

## Key Results
- Ringing frequency identified at ~25 MHz
- Strong reflection due to capacitive DC-link load
- Snubber designed using transmission-line theory
- Significant reduction in ringing amplitude
- Reduced S11 magnitude in EMC band

## Project Structure
- `/Paper` – Final IEEE-style report
- `/LTspice` – Circuit simulations
- `/MATLAB` – Automation scripts

## Author
Humphrey Otieno
Hamburg, Germany


# FPGA-Based Pay-to-Use Washing Machine Controller

## Project Overview

This project was developed collaboratively as part of the
Digital Systems Design course at Ashesi University.

The objective was to design and implement a digital controller
for a pay-to-use washing machine using finite-state machines
(FSMs), sequential logic and digital timing mechanisms.

The controller was designed at the gate level in Logisim,
implemented in Verilog, verified through simulation and
deployed on a Xilinx Basys 3 FPGA.

## System Requirements

### Payment System

- Accept GH₵1 and GH₵2 coins.
- Track accumulated payments.
- Require a minimum payment of GH₵5 before operation.
- Display the outstanding payment on a seven-segment display.

### Washing Machine Operation

The controller is designed to automatically progress through
three operational stages after sufficient payment:

| Stage | Duration (Time Units) |
|-------|----------------------:|
| Washing | 55 |
| Rinsing | 15 |
| Spinning | 5 |
| Total | 75 |

Additional requirements include:

- Pause and resume functionality.
- Automatic transitions between operational stages.
- End-of-cycle indication.
- Display of "End" upon completion.

## System Architecture

The design is organised around two primary finite-state
machines:

### Payment FSM

Responsible for tracking coin inputs, determining the
outstanding balance and enabling the washing machine
operation once the required payment has been received.

### Washing Machine FSM

Responsible for controlling the washing, rinsing and
spinning stages, managing timed state transitions,
handling pause and resume inputs, and indicating
completion of the washing cycle.

## Design Methodology

The project followed a digital hardware design workflow:

1. System requirements analysis.
2. Finite-state machine design and state diagrams.
3. JK flip-flop excitation tables.
4. Boolean equation derivation.
5. Gate-level implementation and simulation in Logisim.
6. RTL implementation in Verilog.
7. Functional verification using Verilog testbenches.
8. FPGA implementation and hardware demonstration.

## Functional Verification

The payment and washing machine controllers were verified
using Verilog testbenches and simulation waveforms.

## FPGA Implementation

The Verilog design was implemented on a Xilinx Basys 3 FPGA
using Xilinx Vivado.

The FPGA implementation demonstrates the transition from
gate-level digital logic design and RTL simulation to
physical hardware implementation.

## Tools and Technologies

| Tool / Technology | Application |
|-------------------|-------------|
| Logisim | Gate-level circuit design and simulation |
| Verilog | RTL implementation and testbench development |
| Xilinx Vivado | FPGA design and implementation |
| Xilinx Basys 3 | Physical hardware platform |
| JK Flip-Flops | Sequential logic design |
| Finite-State Machines | Payment and operational control |


## Technical Skills

- Digital logic design
- Finite-state machine design
- Sequential and combinational circuit design
- Boolean logic and minimisation
- RTL design using Verilog
- Testbench development
- Functional verification
- FPGA implementation
- Hardware debugging

## Project Team

This project was collaboratively designed, implemented
and tested by:

- Austine Wedamdaga Awiah
- Joy Frederick Anaman
- Reuben Asare Badu
- Mirriam Safo

This repository documents the collective engineering
work of the project team.

## Academic Context

- **Institution:** Ashesi University
- **Programme:** Computer Engineering
- **Course:** Digital Systems Design
- **Semester:** Spring 2026
- **Project Type:** Group Engineering Project
- **Completion Date:** April 2026

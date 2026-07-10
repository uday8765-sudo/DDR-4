# DDR4 Memory Verification using SystemVerilog & UVM

## Overview

This project focuses on the functional verification of a **DDR4 (Double Data Rate 4) Memory Module** using **SystemVerilog** and the **Universal Verification Methodology (UVM)**. The verification environment was developed to validate DDR4 read and write operations through constrained-random testing while ensuring protocol compliance using functional coverage.

## Objectives

* Study and understand the DDR4 protocol specification.
* Design an FSM-based DDR4 memory module.
* Develop a reusable UVM verification environment.
* Verify DDR4 read and write functionality.
* Generate constrained-random test scenarios.
* Measure verification completeness using functional coverage.

## Tools & Technologies

* **Language:** SystemVerilog
* **Methodology:** Universal Verification Methodology (UVM)
* **Simulator:** QuestaSim 10.7c

## Features

* FSM-based DDR4 memory design
* Reusable UVM testbench architecture
* Constrained-random stimulus generation
* Read and write transaction verification
* Functional coverage collection
* Coverage report analysis

## Verification Environment

The project follows the standard UVM architecture consisting of:

* Test
* Environment
* Agent
* Sequencer
* Driver
* Monitor
* Sequence Items (Transactions)
* Sequences
* Scoreboard
* Functional Coverage Collector

## Test Scenarios

The following verification scenarios were implemented:

* Memory initialization
* Single write operation
* Single read operation
* Multiple read/write transactions
* Random address generation
* Random data generation
* Boundary address testing
* Constrained-random transaction sequences

## Functional Coverage

Functional coverage was implemented to verify:

* Read operations
* Write operations
* Address space coverage
* Data value coverage
* Transaction combinations
* Protocol operation sequences

Coverage reports were analyzed to evaluate the completeness of the verification process.

## Project Structure

```text
DDR4_Verification/
│
├── rtl/              # DDR4 memory RTL
├── tb/               # Top-level testbench
├── uvm/
│   ├── agent/
│   ├── driver/
│   ├── monitor/
│   ├── sequencer/
│   ├── sequences/
│   ├── scoreboard/
│   └── coverage/
├── tests/            # UVM test cases
├── sim/              # Simulation scripts
└── README.md
```

> *Modify the directory names if they differ from your actual project structure.*

## Verification Flow

```text
DDR4 Specification
        │
        ▼
RTL Design
        │
        ▼
UVM Testbench Development
        │
        ▼
Constrained-Random Test Generation
        │
        ▼
Simulation (QuestaSim)
        │
        ▼
Scoreboard Checking
        │
        ▼
Functional Coverage Analysis
```

## Skills Demonstrated

* SystemVerilog
* Universal Verification Methodology (UVM)
* DDR4 Protocol Verification
* FSM Design
* Constrained-Random Verification
* Functional Coverage
* Coverage-Driven Verification
* Digital Design Verification

## Future Improvements

* SystemVerilog Assertions (SVA)
* Error injection and negative testing
* Regression automation
* Code coverage integration
* DDR4 timing constraint verification

## License

This project was developed for educational and learning purposes.

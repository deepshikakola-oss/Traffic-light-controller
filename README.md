# 🚦 Traffic Signal Controller using Verilog HDL

## 📌 Overview
This project implements a basic Traffic Signal Controller using Verilog HDL. It controls traffic signals for two roads by switching between different signal states.

This is a fundamental digital design project developed to practice Verilog coding and understand sequential logic.

## ⚙️ Features
- Controls traffic signals for two roads.
- Implements Green, Yellow, and Red signal states.
- Uses a clock-driven state transition mechanism.
- Includes Verilog design and testbench code.

## 🛠️ Tools Used
- **Language:** Verilog HDL
- **Code Editor:** Visual Studio Code
- **Simulator:** Icarus Verilog
- **Output Viewer:** VS Code Terminal

## 📂 Project Structure
```text
Traffic-Signal-Controller/
│
├── traffic_controller.v
├── testbench.v
└── README.md
```

## ▶️ Simulation

Compile the Verilog files:

```bash
iverilog -o traffic_sim traffic_controller.v testbench.v
```

Run the simulation:

```bash
vvp traffic_sim
```

## 📊 Simulation Output

The simulation displays the traffic signal states of Road A and Road B at different time intervals.

## 🎯 Learning Outcomes
- Practiced writing Verilog design and testbench code.
- Understood state transitions in a traffic signal controller.
- Gained experience compiling and simulating Verilog locally using VS Code and Icarus Verilog.
- Strengthened the fundamentals of digital design.

## 🚀 Future Scope
Explore more complex traffic control systems with additional roads and advanced control logic.

---

**A small fundamental project as another step in my RTL design journey!**

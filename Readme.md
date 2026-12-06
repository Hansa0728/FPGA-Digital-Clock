
# FPGA Digital Clock using Verilog HDL

## Project Overview

This project implements a 24-hour digital clock using Verilog HDL on the Altera DE2-115 FPGA development board.

The clock displays hours, minutes, and seconds using six seven-segment displays. It includes time adjustment through push buttons, reset functionality, clock division, and input debouncing.

The project demonstrates the implementation of a digital system using RTL design, FPGA development tools, and hardware interfacing.

## Hardware and Software Requirements

| Parameter | Description |
|---|---|
| FPGA Board | Altera DE2-115 |
| Design Language | Verilog HDL |
| FPGA Development Tool | Intel Quartus Prime |
| Simulation Tool | ModelSim |
| Input Clock Frequency | 50 MHz |
| Display | Six 7-segment displays |
| Time Format | 24-hour (HH:MM:SS) |

## Features

- Displays time in 24-hour format (HH:MM:SS).
- Uses six seven-segment displays for time representation.
- Provides hour and minute adjustment through push buttons.
- Includes reset functionality.
- Uses clock division to generate the timing signal.
- Implements push-button debouncing.
- Uses a modular Verilog design.

## Seven-Segment Display Mapping

The six seven-segment displays represent the time as follows:

| Display | Function |
|---|---|
| HEX5 | Hour tens |
| HEX4 | Hour units |
| HEX3 | Minute tens |
| HEX2 | Minute units |
| HEX1 | Second tens |
| HEX0 | Second units |

## Input Signals

| Signal | Function |
|---|---|
| clk | Main clock input |
| sw | Switch input |
| btnC | Reset control |
| btnU | Hour adjustment |
| btnR | Minute adjustment |

## Design Modules

The Verilog implementation includes the following functional blocks:

1. **Digital Clock Module:** Maintains and updates the hour, minute, and second counters.
2. **Slow Clock Module:** Generates a slower timing signal from the main clock.
3. **Debouncing Module:** Helps eliminate unwanted transitions caused by mechanical push-button presses.
4. **D Flip-Flop Module:** Used in the debouncing logic.
5. **Seven-Segment Decoder:** Converts digit values into seven-segment display signals.

## Working Principle

1. The 50 MHz FPGA clock is used as the main clock source.
2. Clock division generates a slower timing signal.
3. The counter logic updates seconds, minutes, and hours.
4. The clock follows a 24-hour time format.
5. Push buttons allow manual adjustment of hours and minutes.
6. Debouncing logic processes push-button inputs.
7. The seven-segment decoder generates the display signals for the time values.

## RTL and Technology Views

The following images show the RTL and technology views of the digital clock design generated during FPGA design analysis.

### RTL View

![RTL View](design/RTL%20View.png)

### Technology View

![Technology View](design/Technology%20view.png)

## Hardware Demonstration

The digital clock was demonstrated using the Altera DE2-115 FPGA development board.

The Hardware folder contains demonstration videos and photographs showing the project running on the FPGA board.

## Project Structure

FPGA-Digital-Clock/
│
├── README.md
│
├── src/
│   └── DigitalCLock.v
│
├── quartus/
│   ├── DigitalClock.qpf
│   └── DigitalClock.qsf
│
├── design/
│   ├── RTL View.png
│   └── Technology view.png
│
├── Hardware/
│   ├── Hardware Video_1
│   ├── Hardware Video_2
│   ├── Hardware Video_3
│   ├── Hardware View_1
│   └── Hardware View_2
│
└── simulation/

## Reference

The Verilog implementation was developed by referring to a YouTube tutorial demonstrating an FPGA-based digital clock using Verilog HDL and Xilinx Vivado.

The tutorial was used as a reference for understanding the RTL implementation and the functional blocks of the digital clock.

## Learning Outcomes

- Understanding RTL design using Verilog HDL.
- Working with FPGA development tools.
- Implementing clock division and digital counters.
- Understanding push-button debouncing.
- Interfacing seven-segment displays with an FPGA.
- Understanding RTL and technology views.
- Exploring FPGA hardware implementation using the Altera DE2-115 board.

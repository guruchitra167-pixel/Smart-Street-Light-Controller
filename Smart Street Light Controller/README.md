# Smart Street Light Controller Using Verilog HDL

## 1. Project Title

Smart Street Light Controller Design and Simulation Using Verilog HDL

## 2. Introduction

A Smart Street Light Controller is a digital system that automatically
controls street lights depending on the surrounding light level and
vehicle or pedestrian movement.

In this project, a Verilog-based controller uses:

- Day/Night sensor
- Motion sensor

The controller operates as follows:

During daytime:
    Light = OFF

During nighttime with no motion:
    Light = DIM

During nighttime with motion:
    Light = BRIGHT

This helps reduce energy consumption while providing sufficient
lighting when movement is detected.

## 3. Objective

The objectives of this project are:

- To design a smart street light controller using Verilog HDL.
- To automatically detect day and night conditions.
- To detect motion.
- To control street light intensity.
- To create a Verilog testbench.
- To simulate and verify the controller.

## 4. Inputs

| Input | Width | Description |
|-------|-------|-------------|
| clk | 1 bit | Clock signal |
| reset | 1 bit | Resets the controller |
| night | 1 bit | Indicates nighttime |
| motion | 1 bit | Indicates vehicle/pedestrian movement |

## 5. Outputs

| Output | Width | Description |
|--------|-------|-------------|
| light_on | 1 bit | Street light enabled |
| brightness | 2 bits | Light brightness level |

## 6. Brightness Levels

| Brightness | Value | Meaning |
|------------|-------|---------|
| OFF | 00 | Light OFF |
| DIM | 01 | Low brightness |
| BRIGHT | 10 | Full brightness |

## 7. Operating Conditions

| Night | Motion | Light | Brightness |
|-------|--------|-------|------------|
| 0 | 0 | OFF | 00 |
| 0 | 1 | OFF | 00 |
| 1 | 0 | ON | 01 (DIM) |
| 1 | 1 | ON | 10 (BRIGHT) |

## 8. Block Diagram

                  +-------------------+
                  |                   |
 Night Sensor --->|                   |
                  | Smart Street      |----> Light ON
 Motion Sensor -->| Light Controller  |----> Brightness
                  |                   |
 Reset ---------->|                   |
                  +-------------------+

## 9. Working Principle

### Daytime

When:

    night = 0

the street light is turned OFF.

    light_on = 0
    brightness = 00

### Nighttime Without Motion

When:

    night = 1
    motion = 0

the street light operates at low brightness.

    light_on = 1
    brightness = 01

### Nighttime With Motion

When:

    night = 1
    motion = 1

the street light operates at full brightness.

    light_on = 1
    brightness = 10

## 10. Applications

Smart street light controllers can be used in:

- City roads
- Highways
- Residential streets
- Parking areas
- College campuses
- Industrial areas
- Smart cities

## 11. Advantages

- Reduces energy consumption.
- Automatically controls lighting.
- Provides brighter light when motion is detected.
- Reduces unnecessary power usage.
- Suitable for FPGA implementation.
- Can be integrated with sensors.

## 12. Project Structure

smart-street-light-controller/
│
├── README.md
│
├── src/
│   └── smart_street_light.v
│
└── testbench/
    └── tb_smart_street_light.v

## 13. Tools Required

The project can be simulated using:

- Icarus Verilog
- GTKWave
- ModelSim
- Vivado

## 14. Simulation

### Compile

    iverilog -o street_sim src/smart_street_light.v testbench/tb_smart_street_light.v

### Run

    vvp street_sim

### Open waveform

    gtkwave smart_street_light.vcd

## 15. Expected Output

### Daytime

    Night = 0
    Motion = 0

    Light = OFF
    Brightness = 00

### Night Without Motion

    Night = 1
    Motion = 0

    Light = ON
    Brightness = 01

### Night With Motion

    Night = 1
    Motion = 1

    Light = ON
    Brightness = 10

## 16. Future Improvements

The project can be extended with:

- LDR sensor interface
- PIR motion sensor
- PWM brightness control
- Solar power monitoring
- Automatic fault detection
- IoT monitoring
- Wireless communication
- Individual control of multiple street lights

## 17. Conclusion

A Smart Street Light Controller was successfully designed using
Verilog HDL.

The controller automatically turns the light OFF during daytime,
keeps the light DIM at night when there is no motion, and increases
the brightness when motion is detected.

The design was verified using a Verilog testbench and simulation.

## 18. Author

Project: Smart Street Light Controller Using Verilog HDL

Language: Verilog HDL

Design Type: Digital Control System

Simulation: Icarus Verilog and GTKWave
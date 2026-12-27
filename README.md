# Agricultural Sensor-Hub RTL Controller

A Verilog HDL digital irrigation-control project. The design reads 12-bit soil-moisture, temperature, humidity, and water-level values and controls a pump-enable output and a low-water alarm.

## Features

- 12-bit digital sensor input interfaces
- Configurable-by-RTL threshold constants in the top module
- Automatic irrigation decision logic
- Low-water-level detection that inhibits the pump and raises an alarm
- Active-low asynchronous reset
- Testbench covering five operating scenarios
- VCD waveform dump for waveform inspection

## Project Structure

```text
Agricultural-Sensor-Hub-SoC/
├── agri_sensor_hub.v       # Top-level module and threshold connections
├── decision_controller.v  # Irrigation decision logic
├── agri_sensor_hub_tb.v   # Simulation testbench
└── README.md
```

## Control Logic

The controller applies the following priority:

1. While reset is asserted, the pump and alarm are off.
2. If the water level is below `water_min`, the pump is disabled and the alarm is asserted.
3. Otherwise, if soil moisture is below its threshold and either temperature is above its threshold or humidity is below its threshold, the pump is enabled.
4. In all other conditions, the pump and alarm are off.

Default thresholds in `agri_sensor_hub.v`:

| Signal | Default threshold |
|---|---:|
| Soil moisture | 1500 |
| Temperature | 3000 |
| Humidity | 400 |
| Minimum water level | 500 |

These are raw 12-bit digital values. Their physical meaning depends on the sensor scaling and interface, which are not implemented in this RTL.

## Files

- **`agri_sensor_hub.v`** — top-level module; instantiates the decision controller.
- **`decision_controller.v`** — sequential control logic for pump and alarm outputs.
- **`agri_sensor_hub_tb.v`** — testbench with normal, dry-soil/high-temperature, dry-soil/low-humidity, low-water, and wet-soil cases.

## Run a Simulation

With Icarus Verilog installed, run these commands from the repository directory:

```bash
iverilog -g2012 -o agri_sim agri_sensor_hub.v decision_controller.v agri_sensor_hub_tb.v
vvp agri_sim
```

The testbench also writes `agri_sensor_hub.vcd`. Open it with GTKWave:

```bash
gtkwave agri_sensor_hub.vcd
```

## Scope and Limitations

This repository contains the digital RTL control block and its testbench. It does not include physical sensor drivers, ADC interfaces, pump hardware, FPGA pin constraints, or a fabricated SoC. The testbench is a simulation environment; verify the design in your target simulator and hardware flow before deployment.

## Tools

- Verilog HDL
- Icarus Verilog (optional simulation)
- GTKWave (optional waveform viewing)
- Synopsys Verdi / simulator tools (if using the original project flow)

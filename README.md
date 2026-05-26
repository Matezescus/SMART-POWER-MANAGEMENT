THIS PROJECT IS IN PROGRESS AND HAVE ERRORS 
Technical Implementation:
The digital logic is developed in Vivado and consists of two main Verilog modules:

DPWM (Digital Pulse Width Modulation): Generates a high-frequency switching signal for the power stage.
PID Controller (Proportional-Integral-Derivative): Processes real-time feedback to maintain precise voltage regulation.
Hardware and Circuitry:
The power stage is constructed on a breadboard and includes:

Switching Element: N-Channel Power MOSFET (IRFZ44N or IRF540N) acting as a high-speed switch.
Gate Driver: TC4420 (or TC4427) IC used to provide the necessary current to drive the MOSFET’s gate capacitance efficiently.
Power Stage Components: A high-speed Schottky diode, a power inductor (100uH - 330uH, min. 1A), and input/output filter capacitors (220μF - 470μF) for DC ripple reduction.
Feedback Sensors: Custom-built current and voltage sensors. A voltage divider is used to scale the output voltage down to a safe range (max. 1V) for the FPGA's analog-to-digital converter (XADC) pins.
Load & Power: A 10Ω (3W) power resistor used for testing, powered by a 9V battery or a 12V power supply.

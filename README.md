# Single-Stage Pipeline Register (Valid/Ready Handshake)

This repository implements a fully synthesizable single-stage pipeline register in SystemVerilog using a standard valid/ready handshake protocol.

The design sits between an input and output interface, accepts data when both `in_valid` and `in_ready` are asserted, and forwards the data to the output with `out_valid`. It correctly handles backpressure from the downstream interface without data loss or duplication.

### Key Features
- Single-entry pipeline buffer (one-stage register)
- Standard valid/ready handshake mechanism
- Correct backpressure handling
- No data loss or data duplication
- Fully synthesizable SystemVerilog design
- Clean reset behavior (empty pipeline on reset)
- Self-contained testbench for functional verification

### Interfaces
**Input Interface**
- `in_valid`: Indicates valid input data
- `in_ready`: Indicates pipeline readiness to accept data
- `in_data`: Input data bus

**Output Interface**
- `out_valid`: Indicates valid output data
- `out_ready`: Indicates downstream readiness
- `out_data`: Output data bus

### Files
- `single_stage_pipeline.sv` — RTL implementation
- `tb_single_stage_pipeline.sv` — Testbench for functional verification

### Applications
- AXI-Stream style data pipelines
- Elastic buffers
- SoC interconnects
- Processor and DSP pipeline stages

This design demonstrates a fundamental hardware flow-control concept commonly used in modern VLSI and SoC architectures.


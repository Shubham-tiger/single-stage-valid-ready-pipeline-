# single-stage-valid-ready-pipeline-
The design sits between an input and output interface, accepts data when both in_valid and in_ready are asserted, and forwards the data to the output with out_valid. It correctly handles backpressure from the downstream interface without data loss or duplication.

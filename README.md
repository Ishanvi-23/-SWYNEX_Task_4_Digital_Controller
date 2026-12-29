# -SWYNEX_Task_4_Digital_Controller
TASK 4 — DOCUMENT TIMING AND RESULTS
Project Overview

This project documents the timing assumptions and functional results of a simulated digital controller.

Project: Digital Controller (Simulated)
Input: practice-data.csv (16 records, 6 fields)
Working output: task4_working_output.csv
Validation: task4_validation_results.csv
Waveform: task4_timing_waveform.png
Report: task4_simulation_report.pdf

DESIGN DESCRIPTION
The digital controller uses four inputs:
reset
enable
input_a
input_b
The output is HIGH only when reset is LOW and all other inputs are HIGH.

Work Completed

Analyzed the supplied practice dataset.
Developed the functional logic.
Generated working output.
Prepared timing waveform documentation.
Performed three validation tests.
Prepared the simulation report.

SIMULATION SETUP
Tool: EDA Playground
Simulator: Icarus Verilog
HDL: Verilog
Design type: Combinational logic

Deliverables
Simulation Report
Working Output
Validation Results
Timing Waveform
Original Practice Dataset

LOGIC INFERRED FROM SUPPLIED PRACTICE DATA

output = NOT(reset) AND enable AND input_a AND input_b.
The output is 1 only for supplied case T08. All other supplied records produce 0.

TIMING ASSUMPTIONS (ILLUSTRATIVE, NOT MEASURED)

Simulation stimulus interval: 10 ns.
Clock: Not used.
Physical propagation delay: Not measured.
Physical timing signoff: Not performed.
Validation Results


WAVEFOM EVIDENCE
The waveform screenshot is included in this repository to demonstrate the simulation inputs and output.

VALIDATION

Test Case| Expected Output| Observed Output| Status Normal operation| 1| 1| PASS Reset active| 0| 0| PASS Enable disabled| 0| 0| PASS Input A disabled| 0| 0| PASS Input B disabled| 0| 0| PASS

REPRODUCTION

1. Keep the original practice-data.csv unchanged.
2. Review data-dictionary.csv for the supplied field meanings.
3. Apply the Boolean rule above to each valid row.
4. Compare observed_output with expected_output in task4_working_output.csv.
5. Review task4_validation_results.csv and the waveform image.
All files are fictional practice materials. No real account or production system was accessed.

LIMITATIONS

This is a functional, truth-table-based simulation/documentation exercise. No HDL, clock input,
propagation-delay measurement, gate-level simulation, FPGA/ASIC implementation, or physical signoff
was supplied or performed. The 5 ns delay and vector intervals are assumptions for visualization only.

Conclusion

The digital controller was simulated successfully. All five test cases produced the expected outputs, and waveform evidence was captured.

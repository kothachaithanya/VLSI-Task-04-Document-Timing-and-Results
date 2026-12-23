
# VLSI Task 04 - Document Timing and Results

## Internship Details

- **Name:** Kotha Chaithanya
- **Organization:** Swynex Technologies
- **Internship Domain:** VLSI Design
- **Task Number:** 04
- **Task Title:** Document Timing and Results
- **Project Title:** Digital Controller
- **Date:** 23 December 2026

## Objective

The objective of this task is to document the timing waveforms, simulation results and validation evidence of the digital controller designed using Verilog HDL.

## Tools Used

- EDA Playground
- Icarus Verilog 12.0
- EPWave Waveform Viewer
- Microsoft Word
- Microsoft Excel
- GitHub

## Design Description

The digital controller consists of four inputs: reset, enable, input_a and input_b, and one output called result.

The output becomes high when reset is 0 and enable, input_a and input_b are all 1. For all other valid binary input combinations, the output remains low.

### Logic Expression

```verilog
assign result = (~reset) & enable & input_a & input_b;
```

## Simulation Timing

| Parameter | Value |
|---|---|
| Time unit | 1 ns |
| Time precision | 1 ps |
| Test case interval | 10 ns |
| Total simulation duration | 180 ns |

## Timing Analysis

- Each test case was executed for 10 ns.
- The total simulation duration was 180 ns.
- The output became high between 70 ns and 80 ns for test case T08.
- The output remained low for all other valid binary input combinations.
- During the two additional synthetic test cases, the output displayed an unknown value (X), matching the expected result.

The timing waveform confirms the functional behavior of the digital controller under the tested conditions.

## Timing Waveform Evidence

![Timing Waveform](timing_waveform.png)

*Figure 1: Timing waveform of the digital controller using EPWave.*

## Simulation Results

| Description | Result |
|---|---|
| Normal test cases | 16 |
| Additional synthetic test cases | 2 |
| Total test cases | 18 |
| Passed test cases | 18 |
| Failed test cases | 0 |
| Success rate | 100% |

All 18 test cases produced the expected simulation results.

## Validation Results

| Test Case | Description | Expected Output | Observed Output | Status |
|---|---|---|---|---|
| T08 | Normal input | 1 | 1 | PASS |
| T17 | Missing input represented by X | X | X | PASS |
| T18 | Constraint violation represented by Z | X | X | PASS |

The 16 normal test cases were based on the provided practice dataset. Two additional synthetic test cases were used to study unknown and high-impedance input conditions in Verilog simulation.

## Simulation Output Evidence

![Simulation Output](simulation_result.png)

*Figure 2: Simulation output showing expected and observed results for all 18 test cases.*

## Simulation Summary Evidence

![Simulation Summary](simulation_summary.png)

*Figure 3: Simulation summary showing 18 passed test cases and zero failed test cases.*

## Project Files

| File Name | Description |
|---|---|
| design.sv | Verilog source code of the digital controller |
| testbench.sv | Testbench used for functional verification |
| practice-data.csv | Original practice dataset |
| data-dictionary.csv | Description of dataset fields |
| validation-template.csv | Original validation template |
| validation-results.csv | Completed validation results |
| timing_waveform.png | Timing waveform evidence |
| simulation_result.png | Detailed simulation output evidence |
| simulation_summary.png | Final simulation summary |
| simulation_report.docx | Editable simulation report |
| simulation_report.pdf | Final simulation report in PDF format |
| README.md | Project documentation |

## Project Workflow

1. Reviewed the digital controller design and provided practice dataset.
2. Used the Verilog design and testbench developed in the previous tasks.
3. Simulated all 16 normal binary input combinations.
4. Executed two additional synthetic test cases.
5. Compared the expected and observed outputs.
6. Generated timing waveforms using EPWave.
7. Captured simulation output and summary evidence.
8. Recorded validation results in the CSV file.
9. Prepared the simulation report in Microsoft Word and exported it as a PDF.
10. Organized the project files and uploaded them to GitHub.

## Steps to Run the Simulation

1. Open EDA Playground.
2. Select Verilog/SystemVerilog as the hardware description language.
3. Select Icarus Verilog 12.0 as the simulator.
4. Paste the contents of design.sv into the design editor.
5. Paste the contents of testbench.sv into the testbench editor.
6. Enable the Open EPWave after run option.
7. Click Run to execute the simulation.
8. Observe the simulation output and compare the expected and observed results.
9. Open EPWave and select the required signals to view the timing waveform.

## Assumptions and Limitations

- The digital controller uses single-bit binary inputs.
- The 16 normal test cases cover all valid binary input combinations.
- The two additional synthetic test cases represent unknown and high-impedance input conditions.
- A PASS for a synthetic test indicates that the observed simulation behavior matches the expected behavior.
- The simulation was performed at the RTL level.
- Physical propagation delays, setup time, hold time and hardware performance were not measured.
- The results demonstrate functional verification under the tested simulation conditions.

## Simulation Report

- [View Simulation Report (PDF)](simulation_report.pdf)
- [View Editable Simulation Report (Word)](simulation_report.docx)
- [View Validation Results](validation-results.csv)

## Simulation Reference

[EDA Playground - Digital Controller Simulation](https://www.edaplayground.com/x/E8uV)

## Learning Outcomes

Through this task, I gained practical knowledge of:

- Verilog HDL simulation
- Timing waveform analysis
- Functional verification
- Testbench validation
- Expected and observed output comparison
- Technical report preparation
- Project documentation using GitHub

## Conclusion

The timing waveforms and simulation results of the digital controller were successfully documented using EDA Playground and EPWave.

All 18 test cases produced the expected results, achieving a 100% pass rate under the tested conditions.

This task helped me improve my understanding of timing waveform analysis, functional verification and technical documentation in VLSI Design.

## Author

**Kotha Chaithanya**

VLSI Design Intern

Swynex Technologies

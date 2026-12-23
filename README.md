\# VLSI Task 04 - Document Timing and Results



\## Internship Details



\- Name: Kotha Chaithanya

\- Organization: Swynex Technologies

\- Internship Domain: VLSI Design

\- Task Number: 04

\- Project Title: Digital Controller

\- Date: 23 December 2026



\## Objective



The objective of this task is to document the timing waveforms, simulation results and validation evidence of the digital controller designed using Verilog HDL.



\## Tools Used



\- EDA Playground

\- Icarus Verilog 12.0

\- EPWave Waveform Viewer

\- Microsoft Word

\- Microsoft Excel



\## Design Description



The digital controller consists of four inputs: reset, enable, input\_a and input\_b, and one output called result.



The output becomes high when reset is 0 and enable, input\_a and input\_b are all 1.



Logic expression:



result = (\~reset) \& enable \& input\_a \& input\_b



\## Simulation Timing



\- Time unit: 1 ns

\- Time precision: 1 ps

\- Test case interval: 10 ns

\- Total simulation duration: 180 ns



The output becomes high between 70 ns and 80 ns for the valid input combination in test case T08.



\## Simulation Results



| Description | Result |

|---|---|

| Normal test cases | 16 |

| Additional synthetic test cases | 2 |

| Total test cases | 18 |

| Passed test cases | 18 |

| Failed test cases | 0 |

| Pass rate | 100% |



\## Validation Results



| Test Case | Expected | Observed | Status |

|---|---|---|---|

| Normal input (T08) | 1 | 1 | PASS |

| Missing input (T17) | X | X | PASS |

| Constraint violation (T18) | X | X | PASS |



The additional synthetic test cases were used to observe the behavior of the controller under unknown and high-impedance input conditions.



\## Timing Waveform Evidence



!\[Timing Waveform](timing\_waveform.png)



\## Simulation Output Evidence



!\[Simulation Output](simulation\_result.png)



\## Simulation Summary Evidence



!\[Simulation Summary](simulation\_summary.png)



\## Project Files



| File | Description |

|---|---|

| design.sv | Verilog design source code |

| testbench.sv | Simulation and validation testbench |

| practice-data.csv | Original practice input data |

| data-dictionary.csv | Description of input data fields |

| validation-template.csv | Original validation template |

| validation-results.csv | Completed validation results |

| timing\_waveform.png | Timing waveform evidence |

| simulation\_result.png | Detailed simulation output |

| simulation\_summary.png | Final simulation summary |

| simulation\_report.docx | Editable simulation report |

| simulation\_report.pdf | Final simulation report |

| README.md | Project documentation |



\## Workflow and Reproduction Steps



1\. Review the original practice data and data dictionary.

2\. Use the digital controller design developed in the previous task.

3\. Open the design and testbench in EDA Playground.

4\. Select Icarus Verilog 12.0 as the simulator.

5\. Enable the EPWave waveform viewer.

6\. Run the simulation.

7\. Compare the expected and observed outputs.

8\. Analyze the timing waveform and signal transitions.

9\. Record the validation results and capture simulation evidence.

10\. Prepare the final simulation report.



\## Assumptions and Limitations



The original practice data contains valid binary input combinations. Two additional synthetic test cases were included to study unknown and high-impedance input conditions.



The missing input condition was represented using X, and the constraint violation was represented using Z.



The simulation was performed at the RTL level. Physical propagation delays, setup time, hold time and hardware performance were not measured.



\## Simulation Report



\[View Simulation Report (PDF)](simulation\_report.pdf)



\## EDA Playground Link



https://www.edaplayground.com/x/E8uV



\## Conclusion



The timing waveforms and simulation results of the digital controller were successfully documented using EDA Playground and EPWave.



All 18 test cases produced the expected results, achieving a 100% pass rate under the tested conditions.



This task helped me understand timing waveform analysis, functional verification and the documentation of Verilog simulation results.



\## Author



Kotha Chaithanya



VLSI Design Intern



Swynex Technologies


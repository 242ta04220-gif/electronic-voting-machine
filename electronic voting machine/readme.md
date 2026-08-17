

A simple FPGA-based Electronic Voting Machine (EVM) designed using
Verilog HDL.

 Features

- Supports 4 candidates
- Candidate selection using 2-bit input
- Vote counting
- Vote validation indicator
- Individual candidate vote counters
- Result display
- Active-high reset
- Simulation testbench included
- VCD waveform generation

Candidate Selection

| Selection | Candidate |
|-----------|-----------|
| 00 | Candidate 1 |
| 01 | Candidate 2 |
| 10 | Candidate 3 |
| 11 | Candidate 4 |
 Inputs

| Signal | Description |
|--------|-------------|
| clk | System clock |
| reset | Reset all vote counts |
| candidate_select | Selects candidate |
| vote | Casts a vote |
| result | Displays selected candidate's votes |

Outputs

| Signal | Description |
|--------|-------------|
| candidate1_votes | Candidate 1 vote count |
| candidate2_votes | Candidate 2 vote count |
| candidate3_votes | Candidate 3 vote count |
| candidate4_votes | Candidate 4 vote count |
| result_votes | Selected candidate's result |
| vote_valid | Indicates a valid vote |

Working

1. Reset the voting machine.
2. Select a candidate using `candidate_select`.
3. Apply a pulse to the `vote` input.
4. The selected candidate's vote count increases by one.
5. Use the `result` input to display the selected candidate's vote count.

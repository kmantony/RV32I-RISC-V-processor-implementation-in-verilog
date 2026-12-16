**single cycle architecture:**
![single cycle architecture](images/single%20cycle/single_cycle_architecture.png)

**single cycle result with no values loaded:**
VCD info: dumpfile single_cycle_processor.vcd opened for output.
time | rst | pc | instruction_word | writeback_result
                   0 | 1 | 00000000 | 00940333 | 00000000
                  10 | 0 | 00000000 | 00940333 | 00000000
                  15 | 0 | 00000004 | 40940333 | 00000000
                  25 | 0 | 00000008 | 00942333 | 00000000
                  35 | 0 | 0000000c | 00946333 | 00000000
                  45 | 0 | 00000010 | 00947333 | 00000000
                  55 | 0 | 00000014 | 00940463 | 00000000
                  65 | 0 | 0000001c | 00442303 | 00000000
                  75 | 0 | 00000020 | 00000013 | 00000000
                  85 | 0 | 00000024 | 00000013 | 00000000
                  95 | 0 | 00000028 | 00000013 | 00000000
                 105 | 0 | 0000002c | 00000013 | 00000000
single_cycle_processor_tb.v:21: $finish called at 110 (1s)
![single cycle result with no values](images/single%20cycle/single_cyclenovalues.png)

**single cycle result with values 5 and 10 pre loaded in registers S0 and S1 respectively (check register.v in single cycle processor folder):**
VCD info: dumpfile single_cycle_processor.vcd opened for output.
time | rst | pc | instruction_word | writeback_result
                   0 | 1 | 00000000 | 00940333 | 00000000
                  10 | 0 | 00000000 | 00940333 | 0000000f
                  15 | 0 | 00000004 | 40940333 | 00000005
                  25 | 0 | 00000008 | 00942333 | 00000000
                  35 | 0 | 0000000c | 00946333 | 0000000f
                  45 | 0 | 00000010 | 00947333 | 00000000
                  55 | 0 | 00000014 | 00940463 | 00000005
                  65 | 0 | 00000018 | 00942223 | 0000000e
                  75 | 0 | 0000001c | 00442303 | 00000005
                  85 | 0 | 00000020 | 00000013 | 00000000
                  95 | 0 | 00000024 | 00000013 | 00000000
                 105 | 0 | 00000028 | 00000013 | 00000000
single_cycle_processor_tb.v:21: $finish called at 110 (1s)
![single cycle result with preloaded values](images/single%20cycle/single_cycle_testvalues.png)

**five stage pipeline architecture:**
![five stage pipeline architecture](images/pipelined%20processor/pipelined_processor.png)

**five stage pipeline result with no values loaded:**
VCD info: dumpfile pipelines_processor.vcd opened for output.
time | rst | PCF | InstrF | ResultW
                   0 | 1 | 00000000 | 00940333 | 00000000
                  10 | 0 | 00000000 | 00940333 | 00000000
                  15 | 0 | 00000004 | 40940333 | 00000000
                  25 | 0 | 00000008 | 00942333 | 00000000
                  35 | 0 | 0000000c | 00946333 | 00000000
                  45 | 0 | 00000010 | 00947333 | 00000000
                  55 | 0 | 00000014 | 00940463 | 00000000
                  65 | 0 | 00000018 | 00942223 | 00000000
                  75 | 0 | 0000001c | 00442303 | 00000000
                  95 | 0 | 00000020 | 00000013 | 00000000
                 105 | 0 | 00000024 | 00000013 | 00000004
pipelined_processor_tb.v:21: $finish called at 110 (1s)
![five stage pipeline result](images/pipelined%20processor/resultwithnovalues.png)
Control hazard observed at t = 75–95:
	• BEQ s0, s1, 8 was fetched at PCF = 00000014 (t = 55).
	• Because s0 == s1 == 0, BEQ resolved as taken two cycles later in EX (t = 75), redirecting PCF to 0x14 + 8 = 0000001C—which made 0000001C (LW) repeat for two clock cycles (75–85 and 85–95) while SW (00000018) still slipped through!


**five stage pipeline with values 5 and 10 pre loaded in registers S0 and S1 respectively (check register.v in single cycle processor folder):**
VCD info: dumpfile single_cycle_processor.vcd opened for output.
time | rst | pc | instruction_word | writeback_result
                   0 | 1 | 00000000 | 00940333 | 00000000
                  10 | 0 | 00000000 | 00940333 | 0000000f
                  15 | 0 | 00000004 | 40940333 | 00000005
                  25 | 0 | 00000008 | 00942333 | 00000000
                  35 | 0 | 0000000c | 00946333 | 0000000f
                  45 | 0 | 00000010 | 00947333 | 00000000
                  55 | 0 | 00000014 | 00940463 | 00000005
                  65 | 0 | 00000018 | 00942223 | 0000000e
                  75 | 0 | 0000001c | 00442303 | 00000005
                  85 | 0 | 00000020 | 00000013 | 00000000
                  95 | 0 | 00000024 | 00000013 | 00000000
                 105 | 0 | 00000028 | 00000013 | 00000000
single_cycle_processor_tb.v:21: $finish called at 110 (1s)
![five stage pipeline result with values preloaded](images/pipelined%20processor/resultpreloaded.png)

**five stage pipeline architecture with hazard handling:**
![five stage pipeline with hazard handling cycle architecture](images/hazard%20handling/hazard_handling.png)
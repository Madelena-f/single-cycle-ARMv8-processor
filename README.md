# Single-Cycle ARMv8 Processor
 This single-cycle processor written in Verilog is used to simulate a processor's architecture to perform operation used in ARM.

# Current Operations Supported

| Type | Instruction |        
| :---: | :---: |
| R | AND |
| R | ADD |
| R | ORR |
| R | SUB |
| I | ADD |
| I | SUB |
| D | STUR |
| D | LDUR |
| B | B |
| CB | CBZ |

# Prerequisites to run

- A Linux environment
  - I used Ubutu, VS Code, and the WLS extension to connect to the Ubutu environment.
- iVerilog installed
  - Commands
  - `sudo apt update`
  - `sudo apt install iverilog gtkwave`
	
# Running
Save all files in a single folder and map to said folder in your preferred Linux terminal.

To run a program, you add instruction inside the instruction memory unit case statement, where the case is the address, and it assigns the instruction memory output data to be the said instruction.

If you want to assign data memory with initial values, it can be done in the data memory unit utilizing the initial_memory task, where it takes in the address and data you want to load.

(***The current test case is credited to Texas A&M University ECEN 350***)

To test the program, add it to the test bench file where you can check the last memory out of your program to what the expected value is.

The following commands can be used to run the test bench:
`iverilog -o sim.vvp -s processor_test_bench *.v`
`vvp sim.vvp`

There is all so a dump file it to run a GTKWave form

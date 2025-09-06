# Water-Tank Management System

<!-- First Section -->
## Team Details
<details>
  <summary>Detail</summary>

  >

  > Semester: 3rd Sem B. Tech. CSE

  > Section: S2

  > Team ID: T-10

  > Member-1: SK Sharhaan Naim, 231CS256, sksharhaannaim.231cs256@nitk.edu.in

  > Member-2: Raazdeep Roy, 231CS246, royraazdeep.231cs246@nitk.edu.in

  > Member-3: Unmesh Khadanga, 231CS261, unmeshkhadanga.231cs261@nitk.edu.in
</details>

<!-- Second Section -->
## Abstract
<details>
  <summary>Detail</summary>
  
  <h3>Motivation</h3> 
  
  Water scarcity is a significant issue in the region surrounding NITK, making
efficient water management crucial for the campus and nearby areas. This project aims to
simulate a water tank management system to optimize water usage and prevent wastage. It
explores how technology can address real-world challenges in managing limited water resources
while providing practical experience in automation and control systems.

***

   <h3>Problem Statement</h3> 
   
   The **Water Tank Management System** simulation is designed to optimize water usage by regulating the flow of four inlet and four outlet pipes. The system continuously monitors the water level and flow rates to maintain balance within the tank. Advanced automation ensures that the system proactively disables pipes when critical water levels—either overflow or underflow thresholds—are reached, preventing waste and ensuring operational safety. Additionally, the system features a real-time dynamic display, showing the estimated time required to either fill or drain the tank based on the current flow rates. This provides a comprehensive overview of the tank's operational status, enhancing both efficiency and water management capabilities.

***

  <h3>Features</h3> 
  <ul>
    <li>Four switches each to control the flow of incoming and outgoing water.</li>
    <li>Real-time dynamic display of water level in the tank.</li>
    <li>Real-time display of time to fill or drain the tank.</li>
    <li>Automatic disabling of incoming/outgoing switches when critical water levels are reached.</li>
    <li>LED indicators for different water levels.</li>
    <li>Simulation of realistic water management scenarios, ensuring efficient tank usage.</li>
  </ul>
</details>

## Functional Block Diagram
<details>
  <summary>
    Flow-Chart
</summary>

>
<h4>Overall Flowchart</h4>

![main_flowchart](https://github.com/user-attachments/assets/f31478b0-f7af-47e5-af58-4ea6d4b529b7)

<h4>Indicator Flowchart</h4>

![indicator_flowchart](https://github.com/user-attachments/assets/d4267e35-10b3-49e8-96b1-65a3f5a32576)

</details>

<!-- Third Section -->
## Working
<details>
  <summary>Detail</summary>

  <br>

The **Water Tank Management System** controls the flow of water into and out of a tank using eight input pipes—four designated for inflow and four for outflow. The system continuously monitors the water level, ensuring a balanced flow by dynamically adjusting based on the enabled pipes. Each pipe has a constant flow rate, and the water flows into the tank if the number of active inflow pipes exceeds the number of outflow pipes. Conversely, if more outflow pipes are active, water drains from the tank.

<h4>Pipe Combination Module:</h4>
The net water flow is determined by a Pipe Combination Module, which calculates the number of active pipes at any given time and encodes this number in binary. The inflow and outflow modules use this to determine the water flow rate, which is then input into a subtractor to calculate the net water change. The output from both modules (after subtraction) is sent to the water tank module to adjust the water level. <br>

The possible pipe combinations are: <br>

No pipes enabled: 0000 <br>
One pipe enabled: 0001 <br>
Two pipes enabled: 0010 <br>
Three pipes enabled: 0011 <br>
Four pipes enabled: 0100 <br> 
<br>
This module manages both the inflow and outflow pipes to ensure proper tracking of water flow.

<h4>Functional Table for Pipe Combination System:</h4>

| **Pipe1** | **Pipe2** | **Pipe3** | **Pipe4** | **Output1** | **Output2** | **Output3** | **Output4** |
|-----------|-----------|-----------|-----------|-------------|-------------|-------------|-------------|
| 0         | 0         | 0         | 0         | 0           | 0           | 0           | 0           |
| 0         | 0         | 0         | 1         | 0           | 0           | 0           | 1           |
| 0         | 0         | 1         | 0         | 0           | 0           | 0           | 1           |
| 0         | 0         | 1         | 1         | 0           | 0           | 1           | 0           |
| 0         | 1         | 0         | 0         | 0           | 0           | 0           | 1           |
| 0         | 1         | 0         | 1         | 0           | 0           | 1           | 0           |
| 0         | 1         | 1         | 0         | 0           | 0           | 1           | 0           |
| 0         | 1         | 1         | 1         | 0           | 0           | 1           | 1           |
| 1         | 0         | 0         | 0         | 0           | 0           | 0           | 1           |
| 1         | 0         | 0         | 1         | 0           | 0           | 1           | 0           |
| 1         | 0         | 1         | 0         | 0           | 0           | 1           | 0           |
| 1         | 0         | 1         | 1         | 0           | 0           | 1           | 1           |
| 1         | 1         | 0         | 0         | 0           | 0           | 1           | 0           |
| 1         | 1         | 0         | 1         | 0           | 0           | 1           | 1           |
| 1         | 1         | 1         | 0         | 0           | 0           | 1           | 1           |
| 1         | 1         | 1         | 1         | 0           | 1           | 0           | 0           |


<br>

<h4>Water Level Indicators:</h4>
The system features nine LED indicators to visually represent the water level in the tank. The first LED indicates whether the tank is empty, while the next eight LEDs represent the water level in increments of 12.5%. Each additional LED illuminates as the water level increases by 12.5%, and all LEDs turn on when the tank reaches full capacity (100%). If the water level decreases, the corresponding LEDs turn off accordingly.

<h4>Functional Table for Water Level Indicator:</h4>

| Level | lights[8] | lights[7] | lights[6] | lights[5] | lights[4] | lights[3] | lights[2] | lights[1] | lights[0] |
|-------|-----------|-----------|-----------|-----------|-----------|-----------|-----------|-----------|-----------|
|   0   |     0     |     0     |     0     |     0     |     0     |     0     |     0     |     0     |     0     |
|  >0   |     1     |     0     |     0     |     0     |     0     |     0     |     0     |     0     |     0     |
|  >7   |     1     |     1     |     0     |     0     |     0     |     0     |     0     |     0     |     0     |
| >14   |     1     |     1     |     1     |     0     |     0     |     0     |     0     |     0     |     0     |
| >22   |     1     |     1     |     1     |     1     |     0     |     0     |     0     |     0     |     0     |
| >29   |     1     |     1     |     1     |     1     |     1     |     0     |     0     |     0     |     0     |
| >37   |     1     |     1     |     1     |     1     |     1     |     1     |     0     |     0     |     0     |
| >44   |     1     |     1     |     1     |     1     |     1     |     1     |     1     |     0     |     0     |
| >52   |     1     |     1     |     1     |     1     |     1     |     1     |     1     |     1     |     0     |
| >59   |     1     |     1     |     1     |     1     |     1     |     1     |     1     |     1     |     1     |

<br>

<h4>Water Level Displays:</h4>
The system includes a Water Level Display that shows the real-time water level in the tank, updating dynamically with changes in the water flow. The water level ranges from 0 (empty) to 60 (full). The display adjusts based on the combination of enabled pipes, increasing when water flows in and decreasing when water flows out. If the net flow rate is zero, the display remains unchanged.

Additionally, a Percentage Display shows the percentage of water in the tank, with 100% corresponding to a full tank (level 60) and 0% indicating an empty tank.

<h4>Fill and Drain Timers:</h4>
The system incorporates two timers: a Fill Timer and a Drain Timer, which dynamically calculate and display the time required to either fill or drain the tank based on the current flow rates. The fill timer is active when water is flowing into the tank, while the drain timer activates during outflow. If no net water flow is occurring, both timers display "dE" (deactivated).

<h4>Binary Display:</h4>
A Binary Display is also included, showing the water level in binary form. This feature is intended for debugging purposes and offers a raw, low-level view of the current water level.

<h4>Time Calculation Module:</h4>
The Time Calculator Module is responsible for computing the time needed to fill or drain the tank. It uses the current water level and the absolute rate of water flow to perform basic subtraction and division, ultimately displaying the result in decimal format using Binary-Coded Decimal (BCD). This module is used for both the fill and drain timers, ensuring accurate and real-time updates.
  


***



</details>

<!-- Fourth Section -->
## Logisim Circuit Diagram
<details>
  <summary>Detail</summary>

  <h4>Main Circuit Diagram</h4>
  
  ![main](https://github.com/user-attachments/assets/72315734-740d-406d-bb24-b03d2ce0da56)

  ***
  
  <h4>Water Tank Module</h4>

  ![water_tank](https://github.com/user-attachments/assets/8094a7e2-96fa-4b3a-bffc-d553f2b083df)

  ***

  <h4>Pipe Flow Combiner System</h4>
  
  ![pipe_combine](https://github.com/user-attachments/assets/eb4dae3e-6773-4e2c-8c90-1dc0b4434388)

  ***

  <h4>Water Level Indicator Driver</h4>
  
  ![indicator](https://github.com/user-attachments/assets/1a2d90ae-9709-44bc-9883-cfd9e705a65e)

  ***

  <h4>Time Calculator</h4>
  
  ![timer](https://github.com/user-attachments/assets/a237f1a5-6bc3-426e-bb94-35f3258e3dc9)

  ***

  <h4>BDC Unit</h4>
  
  ![bdc](https://github.com/user-attachments/assets/e71880f0-1746-4368-878b-617679a0c298)
  
  ***

  <h4>Percentage Converter</h4>

  ![percentage_converter](https://github.com/user-attachments/assets/4acb0408-d471-46fa-b5df-8956afe9c07d)

  ***

</details>


<!-- Fifth Section -->
## Verilog Code
<details>
  <summary>Detail</summary>

  <details>
	  <summary>Gate-Level Modeling Code</summary>

   ```verilog
	module clock(output reg clk);

    initial
    clk = 0;
    
    always
    #1 clk = ~clk;

endmodule	

module pipecombine_gm(input [3:0] pipes, output [3:0] combine);

    wire o1;
    wire a1, a2;
    wire n1, n2;
    wire x1, x2;
    wire t1, t2, t3;

    assign combine[3] = 0;

    and (combine[2], pipes[0], pipes[1], pipes[2], pipes[3]);

    xor (x1, pipes[3], pipes[1]);
    and (t1, pipes[2], x1);
    xor (x2, pipes[2], pipes[1]);
    and (t2, pipes[0], x2);
    not (n1, pipes[0]);
    and (a1, pipes[1], n1);
    not (n2, pipes[2]);
    and (a2, pipes[0], n2);
    or (o1, a1, a2);
    and (t3, pipes[3], o1);
    or (combine[1], t1, t2, t3);

    xor (combine[0], pipes[0], pipes[1], pipes[2], pipes[3]);

endmodule

module display_gm(input [7:0] level, output [8:0] lights);

    wire [7:0] gt0, gt7, gt14, gt22, gt29, gt37, gt44, gt52, gt59;
    
    or(gt0[0], level[7], level[6], level[5], level[4], level[3], level[2], level[1], level[0]);
    assign lights[8] = gt0[0];
    
    and(gt7[0], level[3], level[2], level[1]);
    or(lights[7], gt7[0], level[7], level[6], level[5], level[4]);
    
    and(gt14[0], level[4], level[3]);
    or(lights[6], gt14[0], level[7], level[6], level[5]);
    
    and(gt22[0], level[4], level[3], level[2]);
    or(lights[5], gt22[0], level[7], level[6], level[5]);
    
    and(lights[4], level[5], level[4]);
    
    and(gt37[0], level[5], level[4], level[3]);
    or(lights[3], gt37[0], level[7], level[6]);
    
    and(lights[2], level[6], level[5]);
    
    and(gt52[0], level[6], level[5], level[4]);
    or(lights[1], gt52[0], level[7]);
    
    assign lights[0] = level[7];

endmodule

module timer_bm(input[3:0] change, input[7:0] pending, output reg[7:0] tme);
    always @(change, pending)
    begin
        if(pending == 0 && change == 0) tme = 0;    // already reach
        else if(change[3]) tme = pending / 0;       // not reachable, don't care time
        else tme = (pending + change - 1) / change; // we need ceil roundoff on divide here
    end
endmodule

module watertank(input[3:0] inflow, outflow, input clk, output[7:0] level, output[8:0] disp, percent, output[7:0] timefill, timedrain);
    reg[7:0] lv;
    assign level = lv;
    wire[3:0] i, o;
    pipecombine_gm ain(inflow, i);
    pipecombine_gm aout(outflow, o);
    display_gm l(level, disp);
    timer_bm tfill(i-o, 60-lv, timefill);     // 60 is full
    timer_bm tdrain(o-i, lv, timedrain);
    
    assign percent=lv*5/3;

    initial
    lv = 0;
    
    always @(posedge clk)
    begin
        lv = lv + i - o;
        if(lv[7]) lv = 0;         // underflow
        else if(lv > 60) lv = 60; // overflow
    end
endmodule
   ```
  </details>

  <details>
	  <summary>Data-Flow/Behavioral Modeling Code</summary>

   ```verilog
	module clock(output reg clk);

    initial
    clk = 0;
    
    always
    #1 clk = ~clk;

endmodule	

module pipecombine_dm(input[3:0] pipes, output[3:0] combine);

    assign combine = pipes[0] + pipes[1] + pipes[2] + pipes[3];

endmodule

module display_dm(input[7:0] level, output[8:0] lights);

    assign lights[8] = (level > 0);   // >0%
    assign lights[7] = (level > 7);   // >=12.5%
    assign lights[6] = (level > 14);  // >=25%
    assign lights[5] = (level > 22);  // >=37.5%
    assign lights[4] = (level > 29);  // >=50%
    assign lights[3] = (level > 37);  // >=62.5%
    assign lights[2] = (level > 44);  // >=75%
    assign lights[1] = (level > 52);  // >=87.5%
    assign lights[0] = (level > 59);  // >=100%

endmodule

module timer_bm(input[3:0] change, input[7:0] pending, output reg[7:0] tme);
    always @(change, pending)
    begin
        if(pending == 0 && change == 0) tme = 0;    // already reach
        else if(change[3]) tme = pending / 0;       // not reachable, don't care time
        else tme = (pending + change - 1) / change; // we need ceil roundoff on divide here
    end
endmodule

module watertank(input[3:0] inflow, outflow, input clk, output[7:0] level, output[8:0] disp, percent, output[7:0] timefill, timedrain);
    reg[7:0] lv;
    assign level = lv;
    wire[3:0] i, o;
    pipecombine_dm ain(inflow, i);
    pipecombine_dm aout(outflow, o);
    display_dm l(level, disp);
    timer_bm tfill(i-o, 60-lv, timefill);     // 60 is full
    timer_bm tdrain(o-i, lv, timedrain);
    
    assign percent=lv*5/3;

    initial
    lv = 0;
    
    always @(posedge clk)
    begin
        lv = lv + i - o;
        if(lv[7]) lv = 0;         // underflow
        else if(lv > 60) lv = 60; // overflow
    end
endmodule
   ```
  </details>

  <details>
	  <summary>Testbench Verilog Code</summary>

   ```verilog
	module watertank_tb;
	
	reg[3:0] i,o;
	wire[7:0] l;
	wire[8:0] d,pc;
	wire[7:0] tf,td;
	watertank r(i,o,c,l,d,pc,tf,td);
	wire c;
	clock cl(c);
	
	initial
	begin
		i=0;
		o=0;
		repeat(15) #2 i=i+1;
		repeat(15) #2 i=i-1;
		repeat(15) #2 i=i+1;
		repeat(15) #2 o=o+1;
		repeat(15) #2 i=i-1;
		repeat(15) #2 o=o-1;
		repeat(15) #2 i=i+1;
		#30 $finish;
	end
	
	initial
	begin
		$display("Inflow Pipes|Outflow Pipes|Water Level|Fill Percentage|Fill Time|Drain Time|Indicator");
		$display("------------+-------------+-----------+---------------+---------+---------+----------");
		$monitor("    %4b    |     %4b    |     %2d    |      %3d      |    %2d   |    %2d    |%9b",i,o,l,pc,tf,td,d);
	end
	
endmodule
   ```
  </details>

  <details>
	  <summary>Output</summary>

| Inflow Pipes | Outflow Pipes | Water Level | Fill Percentage | Fill Time | Drain Time | Indicator  |
|--------------|---------------|-------------|-----------------|-----------|------------|------------|
|    0000      |     0000      |      0      |        0        |     x     |     0      | 000000000   |
|    0001      |     0000      |      0      |        0        |    60     |     x      | 000000000   |
|    0001      |     0000      |      1      |        1        |    59     |     x      | 100000000   |
|    0010      |     0000      |      1      |        1        |    59     |     x      | 100000000   |
|    0010      |     0000      |      2      |        3        |    58     |     x      | 100000000   |
|    0011      |     0000      |      2      |        3        |    29     |     x      | 100000000   |
|    0011      |     0000      |      4      |        6        |    28     |     x      | 100000000   |
|    0100      |     0000      |      4      |        6        |    56     |     x      | 100000000   |
|    0100      |     0000      |      5      |        8        |    55     |     x      | 100000000   |
|    0101      |     0000      |      5      |        8        |    28     |     x      | 100000000   |
|    0101      |     0000      |      7      |       11        |    27     |     x      | 100000000   |
|    0110      |     0000      |      7      |       11        |    27     |     x      | 100000000   |
|    0110      |     0000      |      9      |       15        |    26     |     x      | 110000000   |
|    0111      |     0000      |      9      |       15        |    17     |     x      | 110000000   |
|    0111      |     0000      |     12      |       20        |    16     |     x      | 110000000   |
|    1000      |     0000      |     12      |       20        |    48     |     x      | 110000000   |
|    1000      |     0000      |     13      |       21        |    47     |     x      | 110000000   |
|    1001      |     0000      |     13      |       21        |    24     |     x      | 110000000   |
|    1001      |     0000      |     15      |       25        |    23     |     x      | 111000000   |
|    1010      |     0000      |     15      |       25        |    23     |     x      | 111000000   |
|    1010      |     0000      |     17      |       28        |    22     |     x      | 111000000   |
|    1011      |     0000      |     17      |       28        |    15     |     x      | 111000000   |
|    1011      |     0000      |     20      |       33        |    14     |     x      | 111000000   |
|    1100      |     0000      |     20      |       33        |    20     |     x      | 111000000   |
|    1100      |     0000      |     22      |       36        |    19     |     x      | 111000000   |
|    1101      |     0000      |     22      |       36        |    13     |     x      | 111000000   |
|    1101      |     0000      |     25      |       41        |    12     |     x      | 111100000   |
...

  </details>

</details>

## References
<details>
  <summary>Detail</summary>
  
 Automation of water tank management system for residential Areas. Accessed: 2024-09-30.  
   [(https://www.sciencedirect.com/science/article)](https://www.sciencedirect.com/science/article/pii/S2214785322032126?casa_token=IZ9Y_d1nasEAAAAA:mq_tOTKA8ouNXohR9Dd44ZbKt9C3ZTMs-L0tII3JGIGUVjGPHKI-6yCsXz0HnzCX18BwjI1jJ20)
   
</details>


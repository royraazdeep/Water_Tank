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

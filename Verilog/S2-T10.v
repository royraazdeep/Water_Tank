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

module pipecombine_dm(input[3:0] pipes, output[3:0] combine);

    assign combine = pipes[0] + pipes[1] + pipes[2] + pipes[3];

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

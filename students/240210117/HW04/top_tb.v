`timescale 1ns / 1ps
// ============================================================
// 240210117 乐奕子豪  HW04 : 测试平台
// ------------------------------------------------------------
// u_clk1 : PERIOD = 20 ns, DUTY = 50%   （50 MHz，占空比 50%）
// u_clk2 : PERIOD = 40 ns, DUTY = 25%   （25 MHz，占空比 25%）
// ============================================================
module top_tb;
    wire clk1;
    wire clk2;

    clk_gen_o #(20, 50) u_clk1(clk1);
    clk_gen_o #(40, 25) u_clk2(clk2);

    initial
    begin
        $dumpfile("sim.vcd");
        $dumpvars(0, top_tb);
        #200 $finish;
    end
endmodule

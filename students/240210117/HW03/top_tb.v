module top_tb;
wire clk;
wire clk_tens;
reg reset;
reg inhibit;
wire cout_units;
wire cout_tens;
wire [9:0] q_units;
wire [9:0] q_tens;

clk_gen u_clk(clk);

cd4017 u_units(clk, reset, inhibit, cout_units, q_units);

assign clk_tens = ~cout_units;

cd4017 u_tens(clk_tens, reset, inhibit, cout_tens, q_tens);

initial begin
    $dumpfile("sim.vcd");
    $dumpvars(0, top_tb);

    reset = 1'b1;
    inhibit = 1'b0;
    #20;
    reset = 1'b0;
    #2000;
    $finish;
end
endmodule

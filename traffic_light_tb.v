
`timescale 1ns/1ps

module traffic_light_tb;

reg clk;
reg reset;

wire red;
wire yellow;
wire green;

traffic_light uut(
    .clk(clk),
    .reset(reset),
    .red(red),
    .yellow(yellow),
    .green(green)
);

// Clock generation
always #5 clk = ~clk;

initial
begin
 $dumpfile("traffic.vcd");        // Creates waveform file
$dumpvars(0, traffic_light_tb);  // Dumps all signals


    clk = 0;
    reset = 1;
    
    #10 reset = 0;
    
    #100 $finish;
end

initial
begin
    $monitor("Time=%0t RED=%b YELLOW=%b GREEN=%b",
              $time, red, yellow, green);
end

endmodule

`timescale 1ns/1ps

module Program_Counter_Testbench;

reg clk;
reg reset;

wire [31:0] pc;

// DUT instantiation

Program_Counter DUT(
    .clk(clk),
    .reset(reset),
    .pc(pc)
);

// Clock generation: 10 ns

initial begin
    clk = 0;
    forever #5 clk = ~clk;
end

// Test sequence

initial begin
   $dumpfile("PC_waveform.vcd");
    $dumpvars(0, Program_Counter_Testbench);


    $monitor("Time=%0t | Reset=%b | PC=%h",
              $time, reset, pc);

    // Apply reset
    reset = 1;
    #10;

    reset = 0;

    // Check PC increment
    repeat(5) begin
      @(negedge clk);
        #1;
    end

    // Apply reset again
    reset = 1;
    #2;

    if(pc == 32'h00000000)
        $display("RESET TEST PASSED");
    else
        $display("RESET TEST FAILED");

    reset = 0;

    // Check first increment after reset
  @(negedge clk);
    #1;

    if(pc == 32'h00000004)
        $display("INCREMENT TEST PASSED");
    else
        $display("INCREMENT TEST FAILED");

    $display("Final PC = %h", pc);

    $finish;

end

endmodule

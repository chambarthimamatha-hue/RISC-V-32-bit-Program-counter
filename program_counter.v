
module Program_Counter(
    input clk,
    input reset,
    output reg [31:0] pc
);

  always @(negedge clk or posedge reset)
begin
    if (reset)
        pc <= 32'b0;
    else
        pc <= pc + 32'd4;  // Increment PC by 4
end

endmodule

module counter_phase
#(parameter WIDTH = 3)
(
    input wire clk, rst,
    output reg [WIDTH-1:0] phase
);
always @(posedge clk ) begin
    if (rst) begin
        phase <= 0;
    end 
    else 
        phase <= phase + 1;
end
endmodule
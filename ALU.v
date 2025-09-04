module ALU #(parameter WIDTH = 8)
(
    input  wire [WIDTH-1:0] in_a,
    input  wire [WIDTH-1:0] in_b,
    input  wire [2:0]       opcode,
    output reg  [WIDTH-1:0] ALU_Out,
    output wire             a_is_zero

);

    always @(*) begin
        case (opcode)
            3'b000: ALU_Out = in_a; 
            3'b001: ALU_Out = in_a;  
            3'b010: ALU_Out = in_a + in_b;   
            3'b011: ALU_Out = in_a & in_b;  
            3'b100: ALU_Out = in_a ^ in_b; 
            3'b101: ALU_Out = in_b;  
            3'b110: ALU_Out = in_a; 
            3'b111: ALU_Out = in_a;  
            default: ALU_Out = {WIDTH{1'b0}}; 
        endcase
    end
    
    assign a_is_zero =  ! (in_a) ;

endmodule
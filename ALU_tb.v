module ALU_tb ;

    parameter WIDTH = 8;

    reg  [WIDTH-1:0] in_a;
    reg  [WIDTH-1:0] in_b;
    reg  [2:0]       opcode;
    wire [WIDTH-1:0] ALU_Out;
    wire             a_is_zero;

    ALU #(WIDTH) dut (
        .in_a(in_a),
        .in_b(in_b),
        .opcode(opcode),
        .ALU_Out(ALU_Out),
        .a_is_zero(a_is_zero)
    );



    initial begin
        in_a = 8'b00000000;
        in_b = 8'b00000000;
        opcode = 3'b000; 
        #10;
        $display("Test case 1: opcode=000, ALU_Out=%b (expected %b), a_is_zero=%b (expected 1)", ALU_Out, in_a, a_is_zero);

        in_a = 8'b00001111;
        in_b = 8'b00000000;
        opcode = 3'b001; 
        #10;
        $display("Test case 2: opcode=001, ALU_Out=%b (expected %b), a_is_zero=%b (expected 0)", ALU_Out, in_a, a_is_zero);

        in_a = 8'b00001111;
        in_b = 8'b00000001;
        opcode = 3'b010; 
        #10;
        $display("Test case 3: opcode=010, ALU_Out=%b (expected %b), a_is_zero=%b (expected 0)", ALU_Out, in_a + in_b, a_is_zero);

        in_a = 8'b11001100;
        in_b = 8'b10101010;
        opcode = 3'b011; 
        #10;
        $display("Test case 4: opcode=011, ALU_Out=%b (expected %b), a_is_zero=%b (expected 0)", ALU_Out, in_a & in_b, a_is_zero);

        in_a = 8'b11110000;
        in_b = 8'b00001111;
        opcode = 3'b100; 
        #10;
        $display("Test case 5: opcode=100, ALU_Out=%b (expected %b), a_is_zero=%b (expected 0)", ALU_Out, in_a ^ in_b, a_is_zero);
        in_a = 8'b00000000;
        in_b = 8'b11111111;
        opcode = 3'b101;
        #10;
        $display("Test case 6: opcode=101, ALU_Out=%b (expected %b), a_is_zero=%b (expected 1)", ALU_Out, in_b, a_is_zero);
        in_a = 8'b00000000;
        in_b = 8'b00000000; 
        opcode = 3'b110; 
        #10;
        $display("Test case 7: opcode=110, ALU_Out=%b (expected %b), a_is_zero=%b (expected 1)", ALU_Out, in_a, a_is_zero); 
        in_a = 8'b11111111;
        in_b = 8'b00000000; 
        opcode = 3'b111; 
        #10;
        $display("Test case 8: opcode=111, ALU_Out=%b (expected %b), a_is_zero=%b (expected 0)", ALU_Out, in_a, a_is_zero);
        $finish;
    end
endmodule
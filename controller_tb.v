module controller_tb;
reg zero;
reg [2:0] opcode, phase;
wire select , rd , ld_ir , halt , inc_pc , ld_ac , ld_pc , wr , data_en;
// DUT
controller dut(zero, opcode, phase, select , rd , ld_ir , halt , inc_pc , ld_ac , ld_pc , wr , data_en);
initial begin   
    // Test case 1: opcode = 0 (HLT), phase = 0
    opcode = 3'b000; phase = 3'b000; zero = 0;
    #10;
    $display("Test case 1: opcode=0, phase=0 => select=%b", select);
    
    // Test case 2: opcode = 1 (SKZ), phase = 4, zero = 1
    opcode = 3'b001; phase = 3'b100; zero = 1;
    #10;
    $display("Test case 2: opcode=1, phase=4, halt=%b => inc_pc=%b",  halt, inc_pc);
 
    
    $finish;
end
endmodule
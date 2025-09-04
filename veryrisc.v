module veryrisc  
#(parameter pc_width=5,
  parameter  phase__opcode_width=3,
  parameter  mux_width=5,
   parameter ADDR_WIDTH = 5,
    parameter DATA_WIDTH = 8
)  
(
input clk,rst,
output wire halt
);

wire zero, select, inc_pc, ld_ac, ld_ir, ld_pc, rd, wr, data_en;
wire [phase__opcode_width-1:0] phase,opcode;

 controller controller_inst (
 zero,
 opcode, phase,
 select , rd , ld_ir , halt , inc_pc , ld_ac , ld_pc , wr , data_en
);

wire [pc_width-1:0] pc_addr, ir_addr;


counterfunc  #(pc_width)
program_counter (
 .clk(clk),
 .rst(rst), 
    .load(ld_pc),
    .enab(inc_pc),
    .cnt_in(ir_addr),
    .cnt_out(pc_addr)
 );

 counter_phase #(phase__opcode_width)
counter_phase (clk, rst, phase);



wire [DATA_WIDTH-1:0] data;
wire [ADDR_WIDTH-1:0] addr;

memory #(ADDR_WIDTH, DATA_WIDTH)
memory_inst(
clk,
wr, rd, // write enable
addr,
data
);



mux  #(mux_width)
mux_inst(
.in0(ir_addr),
.in1(pc_addr),
.sel(select),
.out(addr)
);

register #(DATA_WIDTH) 
register_ir(
.clk(clk),
 .load(ld_ir),
.rst(rst),
.data_in(data),
.data_out({opcode,ir_addr})
);

wire [DATA_WIDTH-1:0] in_a, ALU_Out;




register #(DATA_WIDTH) 
accumolator(
.clk(clk),
 .load(ld_ac),
.rst(rst),
.data_in(ALU_Out),
.data_out(in_a)
);

ALU #( DATA_WIDTH)
ALU_INST (
.in_a(in_a),
.in_b(data),
.opcode(opcode),
.ALU_Out(ALU_Out),
.a_is_zero(zero)
);


 tri_buf #(DATA_WIDTH)
driver (
.data_in(ALU_Out),
.data_out(data),
.data_en(data_en)
);



endmodule 
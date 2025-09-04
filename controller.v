module controller (
input wire zero,
input wire [2:0] opcode, phase,
output reg select , rd , ld_ir , halt , inc_pc , ld_ac , ld_pc , wr , data_en

);

reg hlt , skz , add , AND , XOR , LDA , ST0 , JMP ;

always @(*) begin
case (opcode)
0:  begin hlt=1; skz=0; add=0; AND=0; XOR=0; LDA=0; ST0=0; JMP=0; end
1: begin skz=1; hlt=0; add=0; AND=0; XOR=0; LDA=0; ST0=0; JMP=0; end
2:begin  add=1; hlt=0; skz=0; AND=0; XOR=0; LDA=0; ST0=0; JMP=0; end
3: begin  AND =1; hlt=0; skz=0; add=0; XOR=0; LDA=0; ST0=0; JMP=0; end
4: begin XOR=1; hlt=0; skz=0; add=0; AND=0; LDA=0; ST0=0; JMP=0; end
5: begin LDA=1; hlt=0; skz=0; add=0; AND=0; XOR=0; ST0=0; JMP=0; end
6: begin ST0=1; hlt=0; skz=0; add=0; AND=0; XOR=0; LDA=0; end
7:  begin JMP=1 ; hlt=0; skz=0; add=0; AND=0; XOR=0; LDA=0; ST0=0; end
default: begin hlt=0; skz=0; add=0; AND=0; XOR=0; LDA=0; ST0=0; JMP=0; end
endcase

 end

 always @(*) begin

case (phase)
0: begin
    select = 1; rd = 0; ld_ir = 0; halt = 0; inc_pc = 0; ld_ac = 0; ld_pc = 0; wr = 0; data_en = 0;
   end
1: begin
    select = 1; rd = 1; ld_ir = 0; halt = 0; inc_pc = 0; ld_ac = 0; ld_pc = 0; wr = 0; data_en = 0;
   end
2: begin
    select = 1; rd = 1; ld_ir = 1; halt = 0; inc_pc = 0; ld_ac = 0; ld_pc = 0; wr = 0; data_en = 0;
   end
3: begin
    select = 1; rd = 1; ld_ir = 1; halt = 0; inc_pc = 0; ld_ac = 0; ld_pc = 0; wr = 0; data_en = 0;
   end
4: begin
    select = 0; rd = 0; ld_ir = 0; halt = hlt; inc_pc = 1; ld_ac = 0; ld_pc = 0; wr = 0; data_en = 0;
   end
5: begin
    select = 0; rd = (add || AND || XOR || LDA)  ; ld_ir = 0; halt = 0; inc_pc = 0; ld_ac = 0; ld_pc = 0; wr = 0; data_en = 0;
   end
6: begin 
    select = 0; rd = (add || AND || XOR || LDA) ; ld_ir = 0; halt = 0; inc_pc = zero && skz ; ld_ac=0;  ld_pc = JMP  ; wr = 0 ; data_en = ST0 ;
   end
7: begin
    select = 0; rd = (add || AND || XOR || LDA); ld_ir = 0; halt = 0; inc_pc = 0 ; ld_ac =(add || AND || XOR || LDA); ld_pc = JMP; wr = ST0 ; data_en = ST0 ;
   end
default: begin
    select = 0; rd = 0; ld_ir = 0; halt = 0; inc_pc = 0; ld_ac = 0; ld_pc = 0; wr = 0; data_en = 0;
   end

endcase

 end

endmodule
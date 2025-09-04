module mux_tb ;

    parameter WIDTH = 8;

    reg  [WIDTH-1:0] in0;
    reg  [WIDTH-1:0] in1;
    reg              sel;
    wire [WIDTH-1:0] out;

    mux #(WIDTH) uut (
        .in0(in0),
        .in1(in1),
        .sel(sel),
        .out(out)
    );

    initial begin
        in0 = 8'b10101010;
        in1 = 8'b01010101;
        sel = 1'b0;
        #10;
        $display("Test case 1: sel=0, out=%b (expected %b)", out, in0);

        sel = 1'b1;
        #10;
        $display("Test case 2: sel=1, out=%b (expected %b)", out, in1);

        in0 = 8'b11110000;
        in1 = 8'b00001111;
        sel = 1'b0;
        #10;
        $display("Test case 3: sel=0, out=%b (expected %b)", out, in0);

        sel = 1'b1;
        #10;
        $display("Test case 4: sel=1, out=%b (expected %b)", out, in1);

        $finish;
    end

endmodule
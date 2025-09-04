module tri_buf_tb ;

    parameter WIDTH = 5;

    reg  [WIDTH-1:0] data_in;
    reg              data_en;
    wire [WIDTH-1:0] data_out;

    tri_buf #(WIDTH) uut (
        .data_in(data_in),
        .data_en(data_en),
        .data_out(data_out)
    );

    initial begin
        data_in = 5'b10101;
        data_en = 1'b1;
        #10;
        $display("Test case 1: data_en=1, data_out=%b (expected %b)", data_out, data_in);

        data_en = 1'b0;
        #10;
        $display("Test case 2: data_en=0, data_out=%b (expected zzzzz)", data_out);

        data_in = 5'b11100;
        data_en = 1'b1;
        #10;
        $display("Test case 3: data_en=1, data_out=%b (expected %b)", data_out, data_in);

        data_en = 1'b0;
        #10;
        $display("Test case 4: data_en=0, data_out=%b (expected zzzzz)", data_out);

        $finish;
    end
endmodule
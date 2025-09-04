module counterfunc
#(
  parameter integer WIDTH=5
 )
 (
  input  wire clk  ,
  input  wire rst  ,
  input  wire load ,
  input  wire enab ,
  input  wire [WIDTH-1:0] cnt_in ,
  output reg  [WIDTH-1:0] cnt_out 
 );

  
//////////////////////////////////////////////////////////////////////////////
//TO DO: DEFINE THE COUNTER COMBINATIONAL LOGIC using FUNCTION AS INSTRUCTED//
//////////////////////////////////////////////////////////////////////////////

function integer cnt_func;  // function name is the o/p of the function
    input rst, load, enab;
    input [WIDTH-1:0] cnt_in, cnt_out;
    
    begin
        if (rst) begin
            cnt_func = 0;
        end else if (load) begin
            cnt_func = cnt_in;
        end else if (enab) begin
            cnt_func = cnt_out + 1;
        end else begin
            cnt_func = cnt_out;
        end
    end
endfunction

  always @(posedge clk)
     cnt_out <= cnt_func (rst, load, enab ,cnt_in, cnt_out); 

endmodule

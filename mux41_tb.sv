`timescale 1ns/1ps

module mux41_tb;
    logic [31:0] a, b, c, d;
    logic [1:0]  sel;
    logic [31:0] out;
    mux41 dut (
        .a(a), .b(b), .c(c), .d(d),
        .sel(sel),
        .out(out)
    );

    initial begin
        a = 32'hAAAA_AAAA; 
        b = 32'hBBBB_BBBB; 
        c = 32'hCCCC_CCCC; 
        d = 32'hDDDD_DDDD; 
        $monitor("Tempo: %0t | sel = %b | out = %h", $time, sel, out);
        for (integer i = 0; i < 4; i++) begin
            sel = i; 
            #10; 
        end
        #10 $stop; 
    end
endmodule

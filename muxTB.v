`timescale 1ps/1ps
module tb_nbmux;
    reg  [7:0] in0, in1;
    reg        sel;
    wire [7:0] out;

    nbmux #(8) uut (.in0(in0), .in1(in1), .sel(sel), .out(out));

    initial begin
    $dumpfile("mux.vcd");   
    $dumpvars(0, tb_nbmux); 
end


    initial begin
        $monitor("sel=%b in0=%b in1=%b out=%b", sel, in0, in1, out);

        in0 = 8'b00001111; in1 = 8'b11110000;

        sel = 0; #10;
        sel = 1; #10;
        sel = 0; #10;

        $finish;
    end
endmodule

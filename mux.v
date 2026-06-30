`timescale 1ps/1ps
module nbmux #(parameter N = 8) (
    input  [N-1:0] in0,   // Input 0
    input  [N-1:0] in1,   // Input 1
    input          sel,   // Select line
    output [N-1:0] out    // Output
);

    assign out = sel ? in1 : in0;

endmodule

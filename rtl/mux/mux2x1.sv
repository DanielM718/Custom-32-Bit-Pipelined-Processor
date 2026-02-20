module mux2x1 (
    input logic [11:0] a,
    input logic [11:0] b,
    input logic select,
    output logic [11:0] out
);
    // if select 0 output a, if select 1 output b
    assign out = select ? b : a;
endmodule

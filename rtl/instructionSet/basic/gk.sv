module gk(
    input logic p1,
    input logic g1,
    input logic p2,
    input logic g2,
    output logic g
);
    always_comb
    begin
        g = g1 | (p1 & g2);
    end
endmodule
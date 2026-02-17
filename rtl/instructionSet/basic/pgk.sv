module pgk(
    input logic p1,
    input logic g1,
    input logic p2,
    input logic g2,
    output logic p,
    output logic g
);
    always_comb
    begin
        p = p1 & p2;
        g = g1 | (p1 & g2);
    end
endmodule
module pgk_buffer(
    input logic p1,
    input logic g1,
    output logic p,
    output logic g
);
    always_comb
    begin
        p = p1;
        g = g1;
    end
endmodule
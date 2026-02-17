module adder_sum (
    input logic a,
    input logic b,
    input logic cin,
    output logic y
);
    always_comb
    begin
        y = a ^ b ^ cin;
    end  
endmodule
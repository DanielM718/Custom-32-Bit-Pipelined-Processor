module adder (
    input logic a,
    input logic b,
    input logic cin,
    output logic y,
    output logic cout
);
    // basic adder
    always_comb
    begin
        y = a ^ b ^ cin;
        cout = (a & b) | (cin & (a ^ b));
    end
    
endmodule
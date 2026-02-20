module instruction_register #(
    parameter instruction_size = 32
) (
    input logic clk,
    input logic rst_n,
    input logic [instruction_size-1:0] instruction_in,
    output logic [instruction_size-1:0] instruction_out
);
    always_ff @(posedge clk)
    begin
        if(!rst_n) begin
            instruction_out <= 32'h000;
        end else begin
            instruction_out <= instruction_in;
        end
    end
endmodule

module pc_register #(
    parameter address_size = 12
) (
    input logic clk,
    input logic rst_n,
    input logic [address_size-1:0] pc_in,
    output logic [address_size-1:0] pc_out
);
    always_ff @(posedge clk)
    begin
        if(!rst_n) begin
            pc_out <= 12'h000;
        end else begin        
            pc_out <= pc_in;
        end
    end
    
endmodule

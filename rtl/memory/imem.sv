module imem #(
    parameter data_width = 32, // 1 word = 32 bits = 4 bytes
    parameter address_space = 12, // 4096 words = 12 bit address space
    parameter depth = 4096,
    parameter string init_hex = "prog.hx" // preload a program
) (
    input logic clk,
    input logic [address_space-1:0] addr_w,
    output logic [data_width-1:0] rdata
);
    logic [data_width-1:0] mem [0:depth-1];
    //logic wr = 1'b1; // read only
    always_ff @(posedge clk)
    begin
        rdata <= mem[addr_w];
    end 

    // this is to bake instructions for later testing
    initial 
    begin
        $readmemh(init_hex, mem, 0, depth-1);
    end
endmodule

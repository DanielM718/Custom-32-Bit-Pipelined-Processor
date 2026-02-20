module instruction_fetch #(
    parameter address_size = 12, // 12 bit address space
    parameter instruction_size = 32 //32 bit instructions
) (
    input logic clk,
    input logic rst_n,
    input logic branch_signal,
    input logic [address_size-1:0] branch_target,
    output logic [instruction_size-1:0] instruction,
    output logic [address_size-1:0] pc
);
    logic [address_size-1:0] next_pc_fetch;
    logic [address_size-1:0] pc_fetch;
    logic [address_size-1:0] inc_pc_fetch;
    logic [instruction_size-1:0] imem_out;

    logic [address_size-1:0] pc_tag;

    mux2x1 select_next_address (
        .a(inc_pc_fetch),
        .b(branch_target),
        .select(branch_signal),
        .out(next_pc_fetch)
    );

    always_comb 
    begin : staticAdder
        inc_pc_fetch = pc_fetch + 12'h001;
    end

    always_ff @(posedge clk)
    begin
        // = is block (typically comb logic) <= non block (typically sequential)
        if(!rst_n) begin
            pc_fetch <= 12'h000;
        end else begin
            pc_fetch <= next_pc_fetch;
        end
    end

    imem select_next_instruction (
        .clk(clk),
        .addr_w(pc_fetch),
        .rdata(imem_out)
    );

    instruction_register ireg(
        .clk(clk),
        .rst_n(rst_n),
        .instruction_in(imem_out),
        .instruction_out(instruction)
    );

    pc_register pc_reg(
        .clk(clk),
        .rst_n(rst_n),
        .pc_in(pc_fetch),
        .pc_out(pc_tag)
    );

    pc_register pc_reg2(
        .clk(clk),
        .rst_n(rst_n),
        .pc_in(pc_tag),
        .pc_out(pc)
    );
endmodule

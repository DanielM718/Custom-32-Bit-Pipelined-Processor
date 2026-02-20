`timescale 1ns/1ps

module tb_instruction_fetch #(
    parameter address_size = 12, // 12 bit address space
    parameter instruction_size = 32 //32 bit instructions
);
    logic clk = 0;
    logic rst_n = 1;
    logic branch_signal = 0;
    logic [address_size-1:0] branch_target = 12'h001;
    logic [instruction_size-1:0] instruction;
    logic [address_size-1:0] pc;

    instruction_fetch dut(
        .clk(clk),
        .rst_n(rst_n),
        .branch_signal(branch_signal),
        .branch_target(branch_target),
        .instruction(instruction),
        .pc(pc)
    );

    // clock
    always #5 clk = !clk; // 100Mhz

    // dump files and vars
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_instruction_fetch);
    end


    task automatic apply_and_check(
        input logic rst_ni,
        input logic branch_signali,
        input logic [address_size-1:0] branch_targeti
    );
        begin
            rst_n = rst_ni;
            branch_signal = branch_signali;
            branch_target = branch_targeti;

            #10;
        end
    endtask

    initial begin
        int i;
        logic rst_nx = 1;
        logic branch_signalx = 0;
        logic [address_size-1:0] branch_targetx = 12'h001;

        for(i = 0; i < 20; i++)
        begin
            apply_and_check(rst_nx, branch_signalx, branch_targetx);
        end

        rst_nx = 0;
        apply_and_check(rst_nx, branch_signalx, branch_targetx); // reset
        apply_and_check(rst_nx, branch_signalx, branch_targetx);
        rst_nx = 1;

        // ensure behavior doesnt change
        for(i = 0; i < 20; i++)
        begin
            apply_and_check(rst_nx, branch_signalx, branch_targetx);
        end
        // branch 
        branch_signalx = 1;
        apply_and_check(rst_nx, branch_signalx, branch_targetx); // branch to 1
        branch_signalx = 0;

        // should start at one and go till the end
        for(i = 1; i < 20; i++)
        begin
            apply_and_check(rst_nx, branch_signalx, branch_targetx);
        end

        $finish(0);
    end
endmodule

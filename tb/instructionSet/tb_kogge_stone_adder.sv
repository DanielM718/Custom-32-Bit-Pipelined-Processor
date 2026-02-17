`timescale 1ns/1ps

module tb_kogge_stone_adder;
    logic [31:0] a; // first operand
    logic [31:0] b; // second operand
    logic [31:0] y; //output

    kogge_stone_adder dut(
        .a(a),
        .b(b),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_kogge_stone_adder);
    end

    task automatic apply_and_check(
        input logic [31:0] ai,
        input logic [31:0] bi
    );
        logic [31:0] exp;
        begin
            a = ai;
            b = bi;

            // run kogge stone
            #1;
            exp = ai + bi;
            if(y !== exp) begin
                $display("FAIL @t=%0t a=%d b=%d y=%d exp=%d", $time, ai, bi, y, exp);
                $fatal(1);
            end
        end
    endtask

    initial begin
        int unsigned seed;
        int i;
        
        seed = 32'h00000001;
        void'($urandom(seed));

        for(i=0; i < 2000; i++) begin
            logic [31:0] ax;
            logic [31:0] bx;
            
            ax = $urandom_range(0, 4000000);
            bx = $urandom_range(0, 4000000);
            apply_and_check(ax, bx);
        end
        $display("PASS: kogge_stone_adder");
        $finish(0);
    end
endmodule
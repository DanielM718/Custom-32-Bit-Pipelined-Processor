// compiler time scaling
// so #1 is 1ns, #5 is 5 ns
`timescale 1ns/1ps

module tb_barrel_shifter;

    // DUT signals
    logic [4:0] shiftAmt; // can shift from 0-31
    logic dir; //0 = left, 1 = right
    logic rotate; // 0 = logical, 1 = rotate
    logic [31:0] x; // input
    logic [31:0] y; // output

    barrel_shifter DUT (
        .shiftAmt(shiftAmt),
        .dir(dir),
        .rotate(rotate),
        .x(x),
        .y(y)
    );

    // reference model
    function automatic logic [31:0] ref_shift(
        input logic [31:0] xi,
        input logic [4:0] sh,
        input logic di,
        input logic rot
    );
        logic [31:0] res;
        int unsigned s;
        begin
            s = sh; //0->31
            if(s == 0) begin
                res = xi;
            end else if (!rot)begin
                // regular logical shift
                res = (!di) ? (xi << s) : (xi >> s);                
            end else
            begin
                //rotate
                if(!di) begin
                    res = (xi << s) | (xi >> (32 - s));
                end else begin
                    res = (xi >> s) | (xi << (32-s));
                end
            end

            return res;
        end
    endfunction

    task automatic apply_and_check(
        input logic [31:0] xi,
        input logic [4:0] sh,
        input logic di,
        input logic rot
    );
        logic [31:0] exp;
        begin
            x = xi;
            shiftAmt = sh;
            dir = di;
            rotate = rot;

            // let combinational settle
            #1;
            exp = ref_shift(xi, sh, di, rot);
            if(y !== exp) begin
                $display("FAIL @t=%0t x=%h sh=%0d dir=%0b rot=%0b got=%h exp=%h", $time, xi, sh, di, rot, y, exp);
                $fatal(1);
            end
        end
    endtask

    // VCD
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb_barrel_shifter);
    end

    // test response
    initial begin
        int unsigned seed;
        int i;

        seed = 32'h00000001;
        void'($urandom(seed));

        // Edge cases
        apply_and_check(32'h0000_0000, 5'd0, 0, 0);
        apply_and_check(32'h0000_0001, 5'd0, 1, 1);
        apply_and_check(32'h8000_0000, 5'd1, 0, 0);
        apply_and_check(32'h8000_0001, 5'd1, 1, 1);

        apply_and_check(32'hDEAD_BEEF, 5'd31, 0, 0);
        apply_and_check(32'hDEAD_BEEF, 5'd31, 1, 0);
        apply_and_check(32'hDEAD_BEEF, 5'd31, 0, 1);
        apply_and_check(32'hDEAD_BEEF, 5'd31, 1, 1);

        // testing all shift amounts for a pattern
        
        for (int s = 0; s < 32; s++) begin
            apply_and_check(32'h0000_0001, s[4:0], 0, 0);
            apply_and_check(32'h0000_0001, s[4:0], 1, 0);
            apply_and_check(32'hF0F0_F0F0, s[4:0], 0, 1);
            apply_and_check(32'h0F0F_0F0F, s[4:0], 1, 1);
        end

        // random vales
        for(i = 0; i < 2000; i++) begin
            logic [31:0] rx;
            logic [4:0] rs;
            logic rd; 
            logic rr;

            rx = $urandom();
            rs = $urandom_range(0, 31);
            rd = $urandom_range(0, 1);
            rr = $urandom_range(0, 1);

            apply_and_check(rx, rs, rd, rr);
        end
        $display("PASS: barrel_shifter (directed + exhaustive + random)");
        $finish(0);
    end
endmodule
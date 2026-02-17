`timescale 1ns/1ps
module tb;
    // variables being test
    logic[4:0] shiftAmt; // can shift from 0-31
    logic dir; //0 = left, 1 = right
    logic rotate; // 0 = logical, 1 = rotate
    logic [31:0] x;
    logic [31:0] y;

    // instantiating the dut
    barrel_shifter dut (
        .shiftAmt(shiftAmt),
        .dir(dir),
        .rotate(rotate),
        .x(x),
        .y(y)
    );

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tb);
    end

    initial begin
        x = 32'h0000_0001;
        shiftAmt = 5'd0;
        dir = 1'b0;
        rotate = 1'b0;

        #5;

        if(y !== x) begin
            $display("Fail : 0 case got %h", y);
        end
        else begin
            $display("OK");
        end

        shiftAmt = 5'd5;

        for (int i = 0; i < 8; i++) begin
            dir ^= 1'b1;
            if(!(i % 2)) begin // every 2 cycles flip
                rotate ^= 1'b1;
            end
            #5; // advances simulation by 5 time step

            if(!rotate) begin
                if(!dir) begin
                    if(y !== 32'h0000_0001 << 5'd5) begin
                        $display("Fail : LSL got %h", y);
                    end
                    else begin
                        $display("OK : LSL");
                    end
                end
                else begin
                    if(y !== 32'h0000_0001 >> 5'd5) begin
                        $display("Fail : LSR got %h", y);
                    end
                    else begin
                        $display("OK : LSR");
                    end
                end
            end
            else begin
                if(!dir) begin
                    if(y !== ((32'h0000_0001 << 5'd5) | (32'h0000_0001 >> (32 -  5'd5)))) begin
                        $display("Fail : ROL got %h", y);
                    end
                    else begin
                        $display("OK : ROL");
                    end
                end
                else begin
                    if(y !== ((32'h0000_0001 >> 5'd5) | (32'h0000_0001 << (32 -  5'd5)))) begin
                        $display("Fail : ROR got %h", y);
                    end
                    else begin
                        $display("OK : ROR");
                    end
                end                
            end
        end
        $finish(0);
    end
endmodule
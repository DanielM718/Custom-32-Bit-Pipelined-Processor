module barrel_shifter (
    input logic[4:0] shiftAmt, // can shift from 0-31
    input logic dir, //0 = left, 1 = right
    input logic rotate, // 0 = logical, 1 = rotate
    input logic [31:0] x,
    output logic [31:0] y
);
    always_comb
    begin
        if(shiftAmt == 5'd0) begin
            y = x;
        end
        else if(!dir) begin
            // if it is rotate x << shift amt will shift it left rest filled with 0
            // to recover what was shifted out we use x >> (w- shiftAmt)
            // this will mask the bits shifted out of x and re apply them on the right side
            // filling in the 0s for x << shiftAmt

            // the other case you just do logical shift
            y = rotate ? ((x << shiftAmt) | (x >> (32 - shiftAmt))) : (x << shiftAmt);
        end 
        else
        begin
            y = rotate ? ((x >> shiftAmt) | (x << (32 - shiftAmt))) : (x >> shiftAmt);
        end
    end     
endmodule
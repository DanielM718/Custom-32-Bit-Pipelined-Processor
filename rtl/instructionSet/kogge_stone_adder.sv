module kogge_stone_adder (
    input logic [31:0] a,
    input logic [31:0] b,
    output logic [31:0] y
);
    logic [31:0] p1;
    logic [31:0] g1;

    logic [31:0] p2;
    logic [31:0] g2;

    logic [31:0] p3;
    logic [31:0] g3;

    logic [31:0] p4;
    logic [31:0] g4;

    logic [31:0] p5;
    logic [31:0] g5;

    logic [31:0] p_dummy; // dead wire

    logic [31:0] carry_out;
    // figure out if each bit will generate or propogate or neither

    assign p1 = a ^ b;
    assign g1 = a & b;

    genvar i;


    // Once that is done standard PGK cascade logic can be used
    generate
        for(i = 1; i < 32; i++) begin : stage1
            pgk u_pgk (p1[i], g1[i], p1[i-1], g1[i-1], p2[i], g2[i]);
        end
        // buffer output
        pgk_buffer u_buf (p1[0], g1[0], p2[0], g2[0]);
    endgenerate


    generate
        for(i = 2; i < 32; i++) begin : stage2
            pgk u_pgk (p2[i], g2[i], p2[i-2], g2[i-2], p3[i], g3[i]);
        end
        for(i = 0; i < 2; i++) begin : stage2_passthrough
            pgk_buffer u_buf (p2[i], g2[i], p3[i], g3[i]);
        end
    endgenerate

    generate
        for(i = 4; i < 32; i++) begin : stage3
            pgk u_pgk (p3[i], g3[i], p3[i-4], g3[i-4], p4[i], g4[i]);
        end
        for(i = 0; i < 4; i++) begin : stage3_passthrough
            pgk_buffer u_buf (p3[i], g3[i], p4[i], g4[i]);
        end
    endgenerate

    generate
        for(i = 8; i < 32; i++) begin : stage4
            pgk u_pgk (p4[i], g4[i], p4[i-8], g4[i-8], p5[i], g5[i]);
        end
        for(i = 0; i < 8; i++) begin : stage4_passthrough
            pgk_buffer u_buf (p4[i], g4[i], p5[i], g5[i]);
        end
    endgenerate

    generate
        for(i = 16; i < 32; i++) begin : stage5
            gk u_gk (p5[i], g5[i], p5[i-16], g5[i-16], carry_out[i]);
        end
        for(i = 0; i < 16; i++) begin : stage5_passthrough
            pgk_buffer u_buf (p5[i], g5[i], p_dummy[i], carry_out[i]);
        end
    endgenerate

    generate
        assign y[0] = p1[0] ^ 1'b0;
        for(i = 1; i < 32; i++) begin : sum_bits
            assign y[i] = p1[i] ^ carry_out[i-1];
        end 
    endgenerate

endmodule
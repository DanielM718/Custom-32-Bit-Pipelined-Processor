// module alu (
//     input logic clk,
//     input logic flush,
//     input logic opCode [7:0], 
//     input logic [31:0] a,
//     input logic [31:0] b,
//     output logic [31:0] y 
// );
//     always_comb begin
//         case (opCode)
//             8'b0000_0000: begin
//                 y = a + b; // addition
//             end
//             8'b0000_0001: begin
//                 y = a - b; // subtraction
//             end
//             8'b0000_0010: begin
//                 y = a & b; // bitwise AND
//             end
//             8'b0000_0011: begin
//                 y = a | b; // bitwise or
//             end
//             default: begin
//                 y = a + b;
//             end
//         endcase
        
//     end
    
// endmodule
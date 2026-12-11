`timescale 1ns/1ps

module alu (
    input  [7:0] A,
    input  [7:0] B,
    input  [3:0] ALU_Sel,

    output reg [7:0] Result,
    output reg Carry,
    output Zero,
    output reg Overflow
);

    reg [8:0] temp;

    always @(*) begin

        Result   = 8'b00000000;
        Carry    = 1'b0;
        Overflow = 1'b0;
        temp     = 9'b0;

        case (ALU_Sel)

            4'b0000: begin
                temp = {1'b0, A} + {1'b0, B};
                Result = temp[7:0];
                Carry = temp[8];
                Overflow = (~(A[7] ^ B[7])) &
                            (A[7] ^ Result[7]);
            end

            4'b0001: begin
                temp = {1'b0, A} - {1'b0, B};
                Result = temp[7:0];
                Carry = ~temp[8];
                Overflow = (A[7] ^ B[7]) &
                           (A[7] ^ Result[7]);
            end

            4'b0010: Result = A & B;

            4'b0011: Result = A | B;

            4'b0100: Result = A ^ B;

            4'b0101: Result = ~A;

            4'b0110: Result = A << B[2:0];

            4'b0111: Result = A >> B[2:0];

            4'b1000: begin
                temp = {1'b0, A} + 9'd1;
                Result = temp[7:0];
                Carry = temp[8];
            end

            4'b1001: begin
                temp = {1'b0, A} - 9'd1;
                Result = temp[7:0];
                Carry = ~temp[8];
            end

            default: Result = 8'b00000000;

        endcase
    end

    assign Zero = (Result == 8'b00000000);

endmodule


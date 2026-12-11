
`timescale 1ns/1ps

module alu_tb;

    reg [7:0] A, B;
    reg [3:0] ALU_Sel;

    wire [7:0] Result;
    wire Carry, Zero, Overflow;

    alu uut (
        .A(A),
        .B(B),
        .ALU_Sel(ALU_Sel),
        .Result(Result),
        .Carry(Carry),
        .Zero(Zero),
        .Overflow(Overflow)
    );

    initial begin

        A = 8'd20;
        B = 8'd10;

        ALU_Sel = 4'b0000; #10; // ADD
        ALU_Sel = 4'b0001; #10; // SUB
        ALU_Sel = 4'b0010; #10; // AND
        ALU_Sel = 4'b0011; #10; // OR
        ALU_Sel = 4'b0100; #10; // XOR
        ALU_Sel = 4'b0101; #10; // NOT
        ALU_Sel = 4'b0110; #10; // SLL
        ALU_Sel = 4'b0111; #10; // SRL
        ALU_Sel = 4'b1000; #10; // INC
        ALU_Sel = 4'b1001; #10; // DEC

        A = 8'd255;
        B = 8'd1;
        ALU_Sel = 4'b0000; #10;

        A = 8'd0;
        B = 8'd1;
        ALU_Sel = 4'b0001; #10;

        $finish;

    end

    initial begin
        $monitor(
            "Time=%0t A=%d B=%d Sel=%b Result=%d Carry=%b Zero=%b Overflow=%b",
            $time, A, B, ALU_Sel,
            Result, Carry, Zero, Overflow
        );
    end

endmodule


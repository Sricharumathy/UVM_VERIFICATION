module alu32 (
    input  [31:0] A, B,
    input  [3:0]  opcode,
    output reg [31:0] result,
    output reg C, V, Z, N
);
    reg [32:0] sum;

    always @(*) begin
        result = 32'b0;
        sum    = 33'b0;
        C = 0; V = 0;

        case (opcode)
            4'b0000: result = 32'b0;     // CLEAR

            4'b0001: begin               // ADD
                sum    = {1'b0, A} + {1'b0, B};
                result = sum[31:0];
                C      = sum[32];
                V      = (A[31] == B[31]) && (result[31] != A[31]);
            end

            4'b0010: begin               // SUB
                sum    = {1'b0, A} + {1'b0, ~B} + 33'd1;
                result = sum[31:0];
                C      = sum[32];
                V      = (A[31] != B[31]) && (result[31] != A[31]);
            end

            4'b0011: result = A & B;                  // AND
            4'b0100: result = A | B;                  // OR
            4'b0101: result = ~A;                     // NOT
            4'b0110: result = A ^ B;                  // XOR
            4'b0111: result = A << B[4:0];            // SLL
            4'b1000: result = A >> B[4:0];            // SRL
            4'b1001: result = $signed(A) >>> B[4:0];  // SRA

            default: result = 32'b0;
        endcase

        Z = (result == 32'b0);
        N = result[31];
    end
endmodule

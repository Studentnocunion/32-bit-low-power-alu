
module ALU_32bit (
    input  wire [31:0] A,
    input  wire [31:0] B,
    input  wire [3:0]  opcode,

    output reg  [31:0] result,
    output reg         zero,
    output reg         carry,
    output reg         overflow,
    output reg         negative
);

    // Shared adder control
    wire subtract_enable;
    wire [31:0] modified_B;
    wire [32:0] adder_result;

    wire add_overflow;
    wire sub_overflow;

    // Use subtraction for SUB, SLT and SLTU
    assign subtract_enable =
        (opcode == 4'b0001) ||
        (opcode == 4'b1001) ||
        (opcode == 4'b1010);

    // Two's-complement subtraction:
    // A - B = A + (~B) + 1
    assign modified_B = B ^ {32{subtract_enable}};

    // Shared 33-bit adder preserves carry-out
    assign adder_result =
        {1'b0, A} + {1'b0, modified_B} + subtract_enable;

    // Signed overflow detection
    assign add_overflow =
        (~(A[31] ^ B[31])) &
        (adder_result[31] ^ A[31]);

    assign sub_overflow =
        (A[31] ^ B[31]) &
        (adder_result[31] ^ A[31]);

    // Combinational ALU operation selection
    always @(*) begin

        // Default values
        result   = 32'b0;
        zero     = 1'b0;
        carry    = 1'b0;
        overflow = 1'b0;
        negative = 1'b0;

        case (opcode)

            // ADD
            4'b0000: begin
                result   = adder_result[31:0];
                carry    = adder_result[32];
                overflow = add_overflow;
            end

            // SUB
            4'b0001: begin
                result   = adder_result[31:0];
                carry    = adder_result[32];
                overflow = sub_overflow;
            end

            // AND
            4'b0010: result = A & B;

            // OR
            4'b0011: result = A | B;

            // XOR
            4'b0100: result = A ^ B;

            // NOT A
            4'b0101: result = ~A;

            // Shift left logical
            4'b0110: result = A << B[4:0];

            // Shift right logical
            4'b0111: result = A >> B[4:0];

            // Shift right arithmetic
            4'b1000: result = $signed(A) >>> B[4:0];

            // Signed less-than
            4'b1001:
                result = {31'b0, (adder_result[31] ^ sub_overflow)};

            // Unsigned less-than
            4'b1010:
                result = {31'b0, (~adder_result[32])};

            // Invalid opcode
            default: begin
                result   = 32'b0;
                zero     = 1'b0;
                carry    = 1'b0;
                overflow = 1'b0;
                negative = 1'b0;
            end

        endcase

        // Flags for valid operations
        if (opcode <= 4'b1010) begin
            zero     = (result == 32'b0);
            negative = result[31];
        end

    end

endmodule


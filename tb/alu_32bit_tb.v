
`timescale 1ns/1ps

module alu_32bit_tb;

    reg  [31:0] A, B;
    reg  [3:0] opcode;

    wire [31:0] result;
    wire zero, carry, overflow, negative;

    ALU_32bit dut (
        .A(A),
        .B(B),
        .opcode(opcode),
        .result(result),
        .zero(zero),
        .carry(carry),
        .overflow(overflow),
        .negative(negative)
    );

    initial begin

        $dumpfile("sim/alu_wave.vcd");
        $dumpvars(0, alu_32bit_tb);

        // Test ADD
        A = 32'd10; B = 32'd5; opcode = 4'b0000;
        #10;
        $display("ADD: %d", result);

        // Test SUB
        A = 32'd10; B = 32'd5; opcode = 4'b0001;
        #10;
        $display("SUB: %d", result);

        // Test AND
        A = 32'hF0F0; B = 32'h0FF0; opcode = 4'b0010;
        #10;
        $display("AND: %h", result);

        // Test OR
        A = 32'hF0F0; B = 32'h0FF0; opcode = 4'b0011;
        #10;
        $display("OR: %h", result);

        // Test XOR
        A = 32'hF0F0; B = 32'h0FF0; opcode = 4'b0100;
        #10;
        $display("XOR: %h", result);

        // Test NOT
        A = 32'h0000000F; B = 0; opcode = 4'b0101;
        #10;
        $display("NOT: %h", result);

        // Test SLL
        A = 32'd3; B = 32'd2; opcode = 4'b0110;
        #10;
        $display("SLL: %d", result);

        // Test SRL
        A = 32'd16; B = 32'd2; opcode = 4'b0111;
        #10;
        $display("SRL: %d", result);

        // Test SRA
        A = 32'h80000000; B = 32'd1; opcode = 4'b1000;
        #10;
        $display("SRA: %h", result);

        // Test SLT
        A = 32'hFFFFFFFF; B = 32'd1; opcode = 4'b1001;
        #10;
        $display("SLT: %d", result);

        // Test SLTU
        A = 32'hFFFFFFFF; B = 32'd1; opcode = 4'b1010;
        #10;
        $display("SLTU: %d", result);

        // Test invalid opcode
        A = 32'd10; B = 32'd5; opcode = 4'b1111;
        #10;
        $display("INVALID: %h", result);

        

        // =================================
        // STATUS FLAG TESTS
        // =================================

        // Test 1: Signed ADD overflow
        A = 32'h7FFFFFFF;
        B = 32'h00000001;
        opcode = 4'b0000;
        #10;
        $display("ADD overflow: R=%h Z=%b C=%b V=%b N=%b",
                 result, zero, carry, overflow, negative);

        // Expected: R=80000000 Z=0 C=0 V=1 N=1

        // Test 2: ADD carry and zero
        A = 32'hFFFFFFFF;
        B = 32'h00000001;
        opcode = 4'b0000;
        #10;
        $display("ADD carry: R=%h Z=%b C=%b V=%b N=%b",
                 result, zero, carry, overflow, negative);

        // Expected: R=00000000 Z=1 C=1 V=0 N=0

        // Test 3: SUB borrow
        A = 32'h00000000;
        B = 32'hFFFFFFFF;
        opcode = 4'b0001;
        #10;
        $display("SUB borrow: R=%h Z=%b C=%b V=%b N=%b",
                 result, zero, carry, overflow, negative);

        // Expected: R=00000001 Z=0 C=0 V=0 N=0

        // Test 4: Signed SUB overflow
        A = 32'h80000000;
        B = 32'h00000001;
        opcode = 4'b0001;
        #10;
        $display("SUB overflow: R=%h Z=%b C=%b V=%b N=%b",
                 result, zero, carry, overflow, negative);

        // Expected: R=7FFFFFFF Z=0 C=1 V=1 N=0

        // Test 5: Logic operation producing zero
        A = 32'h00000000;
        B = 32'hFFFFFFFF;
        opcode = 4'b0010;
        #10;
        $display("AND zero: R=%h Z=%b C=%b V=%b N=%b",
                 result, zero, carry, overflow, negative);

        // Expected: R=00000000 Z=1 C=0 V=0 N=0

        // Test 6: Logic operation producing negative result
        A = 32'h00000000;
        B = 32'h00000000;
        opcode = 4'b0101;
        #10;
        $display("NOT negative: R=%h Z=%b C=%b V=%b N=%b",
                 result, zero, carry, overflow, negative);

        // Expected: R=FFFFFFFF Z=0 C=0 V=0 N=1

  $finish;
    end

endmodule

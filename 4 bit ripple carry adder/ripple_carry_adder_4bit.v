```verilog
// ============================================================
// 4-Bit Ripple Carry Adder
//
// Adds two 4-bit binary numbers.
//
// Inputs:
// A[3:0]  - First 4-bit number
// B[3:0]  - Second 4-bit number
// Cin     - Initial carry input
//
// Outputs:
// Sum[3:0] - 4-bit sum
// Cout     - Final carry output
//
// The carry output from each full adder is connected to the
// carry input of the next full adder.
// ============================================================

module ripple_carry_adder_4bit (
    input  wire [3:0] A,
    input  wire [3:0] B,
    input  wire       Cin,
    output wire [3:0] Sum,
    output wire       Cout
);

    wire C1;
    wire C2;
    wire C3;

    // Least Significant Bit
    full_adder FA0 (
        .A(A[0]),
        .B(B[0]),
        .Cin(Cin),
        .Sum(Sum[0]),
        .Cout(C1)
    );

    // Second bit
    full_adder FA1 (
        .A(A[1]),
        .B(B[1]),
        .Cin(C1),
        .Sum(Sum[1]),
        .Cout(C2)
    );

    // Third bit
    full_adder FA2 (
        .A(A[2]),
        .B(B[2]),
        .Cin(C2),
        .Sum(Sum[2]),
        .Cout(C3)
    );

    // Most Significant Bit
    full_adder FA3 (
        .A(A[3]),
        .B(B[3]),
        .Cin(C3),
        .Sum(Sum[3]),
        .Cout(Cout)
    );

endmodule
```

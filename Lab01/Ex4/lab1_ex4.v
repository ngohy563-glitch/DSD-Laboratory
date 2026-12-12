
module full_adder_STRU(
    input A, B, Cin,
    output Sum, Carry
);
    wire x, y, z;

    xor g1(x, A, B);
    xor g2(Sum, x, Cin);
    and g3(y, x, Cin);
    and g4(z, A, B);
    or g5(Carry, z, y);
endmodule


module four_bit_adder_STRU(
    input cin,
    input [3:0] a, b,
    output [3:0] s,
    output cout
);
    wire [2:0] w_carry;

    full_adder_STRU C1(a[0], b[0], cin,        s[0], w_carry[0]);
    full_adder_STRU C2(a[1], b[1], w_carry[0], s[1], w_carry[1]);
    full_adder_STRU C3(a[2], b[2], w_carry[1], s[2], w_carry[2]);
    full_adder_STRU C4(a[3], b[3], w_carry[2], s[3], cout);
endmodule


module lab1_ex4(
    input [8:0] SW,
    output [4:0] LEDR
);
    four_bit_adder_STRU DUT (
        .a(SW[8:5]),
        .b(SW[4:1]),
        .cin(SW[0]),
        .s(LEDR[4:1]),
        .cout(LEDR[0])
    );
endmodule

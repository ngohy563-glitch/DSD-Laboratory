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


module lab1_ex3(SW, LEDR);

    input [2:0] SW;
    output [1:0] LEDR;

    full_adder_STRU DUT (
        .A(SW[2]),
        .B(SW[1]),
        .Cin(SW[0]),
        .Sum(LEDR[1]),
        .Carry(LEDR[0])
    );

endmodule
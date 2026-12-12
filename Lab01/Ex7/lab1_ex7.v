module mux41_structural(
    input i0, i1, i2, i3,
    input s0, s1,
    output y
);
    wire n_s0, n_s1, a0, a1, a2, a3;

    not g0(n_s0, s0);
    not g1(n_s1, s1);

    and g2(a0, i0, n_s0, n_s1);
    and g3(a1, i1, n_s1, s0);
    and g4(a2, i2, s1, n_s0);
    and g5(a3, i3, s1, s0);

    or g6(y, a0, a1, a2, a3);
endmodule

module mux161_structural(
    input [15:0] d,
    input s0, s1, s2, s3,
    output y
);
    wire m0, m1, m2, m3;

    mux41_structural MUX0 (
        .i0(d[0]), .i1(d[1]), .i2(d[2]), .i3(d[3]),
        .s0(s0), .s1(s1), .y(m0)
    );

    mux41_structural MUX1 (
        .i0(d[4]), .i1(d[5]), .i2(d[6]), .i3(d[7]),
        .s0(s0), .s1(s1), .y(m1)
    );

    mux41_structural MUX2 (
        .i0(d[8]), .i1(d[9]), .i2(d[10]), .i3(d[11]),
        .s0(s0), .s1(s1), .y(m2)
    );

    mux41_structural MUX3 (
        .i0(d[12]), .i1(d[13]), .i2(d[14]), .i3(d[15]),
        .s0(s0), .s1(s1), .y(m3)
    );

    mux41_structural MUX4 (
        .i0(m0), .i1(m1), .i2(m2), .i3(m3),
        .s0(s2), .s1(s3), .y(y)
    );
endmodule

module lab1_ex7(
    input [9:0] SW,
    output [0:0] LEDR
);
    wire [15:0] data;

	 assign data = 16'h6996;

    mux161_structural DUT (
        .d(data),
        .s0(SW[0]),
        .s1(SW[1]),
        .s2(SW[2]),
        .s3(SW[3]),
        .y(LEDR[0])
    );
endmodule
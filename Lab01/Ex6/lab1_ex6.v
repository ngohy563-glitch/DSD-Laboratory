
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

module mux41_df(
    input i0, i1, i2, i3,
    input s0, s1,
    output y
);
    assign y = (i0 & ~s1 & ~s0) |
               (i1 & ~s1 & s0)  |
               (i2 & s1 & ~s0)  |
               (i3 & s1 & s0);
endmodule

module mux41beh_v1(
    input [3:0] in,
    input [1:0] s,
    output reg y
);
    always @(*) begin
        if (s[1] == 0 && s[0] == 0)
            y = in[0];
        else if (s[1] == 0 && s[0] == 1)
            y = in[1];
        else if (s[1] == 1 && s[0] == 0)
            y = in[2];
        else
            y = in[3];
    end
endmodule

module mux41beh_v2(
    input [3:0] in,
    input [1:0] s,
    output reg y
);
    always @(*) begin
        case ({s[1], s[0]})
            2'b00: y = in[0];
            2'b01: y = in[1];
            2'b10: y = in[2];
            2'b11: y = in[3];
            default: y = 1'b0;
        endcase
    end
endmodule

module lab1_ex6(
    input [5:0] SW,
    output [0:0] LEDR
);
    mux41beh_v2 DUT (
        .in({SW[3], SW[2], SW[1], SW[0]}),
        .s({SW[5], SW[4]}),
        .y(LEDR[0])
    );
endmodule

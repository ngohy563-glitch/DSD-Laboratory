
module mux21_data_flow(
    input i0, i1, sel,
    output y
);
    assign y = (i0 & (~sel)) | (i1 & sel);
endmodule


module mux21_Behavioural(
    input i0, i1, sel,
    output reg y
);
    always @(*) begin
        if (sel == 0)
            y = i0;
        else
            y = i1;
    end
endmodule


module mux21_structural(
    input i0, i1, sel,
    output y
);
    wire net1, net2, net3;

    not g1(net1, sel);
    and g2(net2, i1, sel);
    and g3(net3, i0, net1);
    or g4(y, net3, net2);
endmodule


module lab1_ex5(
    input [2:0] SW,
    output [0:0] LEDR
);
	 mux21_structural DUT (
        .i0(SW[0]),
        .i1(SW[1]),
        .sel(SW[2]),
        .y(LEDR[0])
    );
endmodule

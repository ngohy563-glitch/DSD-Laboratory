module allgate_DF (a, b, yand, yor, ynot, ynand, ynor, yxor, yxnor);

    input a, b;
    output yand, yor, ynot, ynand, ynor, yxor, yxnor;

    assign yand  = a & b;
    assign yor   = a | b;
    assign ynot  = ~a;
    assign ynand = ~(a & b);
    assign ynor  = ~(a | b);
    assign yxor  = a ^ b;
    assign yxnor = ~(a ^ b);

endmodule


module lab1_ex1 (SW, LEDR);

    input  [1:0] SW;
    output [8:0] LEDR;

    assign LEDR[8] = SW[1];
    assign LEDR[7] = SW[0];

    allgate_DF DUT (
        SW[1],
        SW[0],
        LEDR[6],
        LEDR[5],
        LEDR[4],
        LEDR[3],
        LEDR[2],
        LEDR[1],
        LEDR[0]
    );

endmodule
module sync_counter_4bit_using_JK(
    input clk,
    output [3:0] Q
);

wire Q0, Q1, Q2, Q3;
wire Qc0, Qc1, Qc2, Qc3;

// -----------------------------
// J-K excitation equations
// -----------------------------
assign J0 = 1;             assign K0 = 1;                 // FF0 toggles always
assign J1 = Q0;            assign K1 = Q0;                // FF1 toggles when Q0=1
assign J2 = Q0 & Q1;       assign K2 = Q0 & Q1;           // FF2 toggles when Q0&Q1=1
assign J3 = Q0 & Q1 & Q2;  assign K3 = Q0 & Q1 & Q2;      // FF3 toggles when Q0&Q1&Q2=1

// -----------------------------
// Instantiate 4 JK flip-flops
// -----------------------------
JK_flipflop FF0(Q0, Qc0, J0, K0, clk);
JK_flipflop FF1(Q1, Qc1, J1, K1, clk);
JK_flipflop FF2(Q2, Qc2, J2, K2, clk);
JK_flipflop FF3(Q3, Qc3, J3, K3, clk);

assign Q = {Q3, Q2, Q1, Q0};

endmodule


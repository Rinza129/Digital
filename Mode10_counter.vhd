`include "master_slave_JKFF.v"
module Mode10_counter(Q,Clk);

input Clk;
output[3:0]Q;

wire[3:0]Qbar;
wire Clr;
reg J=1,K=1;

nand(Clr,Q[3],Q[1]);

master_slave_JKFF msjkff0 (J, K, Clk, Clr, Q[0], Qbar[0]);
master_slave_JKFF msjkff1 (J, K, Q[0], Clr, Q[1], Qbar[1]);
master_slave_JKFF msjkff2 (J, K, Q[1], Clr, Q[2], Qbar[2]);
master_slave_JKFF msjkff3 (J, K, Q[2], Clr, Q[3], Qbar[3]);

endmodule



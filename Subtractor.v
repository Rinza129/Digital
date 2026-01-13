module Subtractor(S,Cout,A,B,mode);

input[3:0] A,B;
input mode;

output[3:0] S;
output Cout;

wire[3:0] D;
xor(D[0],B[0],mode);
xor(D[1],B[1],mode);
xor(D[2],B[2],mode);
xor(D[3],B[3],mode);

RippleAdder R1(S,Cout,A,D,mode);
endmodule




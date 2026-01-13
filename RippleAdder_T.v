module RippleAdder(S,Cout,A,B,Cin);
input[3:0] A,B;
input Cin;
output[3:0] S;
output Cout;
wire[2:0] C;
FullAdder f0(S[0],C[0],A[0],B[0],Cin);
FullAdder f1(S[1],C[1],A[1],B[1],C[0]);
FullAdder f2(S[2],C[2],A[2],B[2],C[1]);
FullAdder f3(S[3],Cout,A[3],B[3],C[2]);

endmodule


module TB_RA();
reg[3:0] A,B;
reg Cin;
wire[3:0] S;
wire Cout;

RippleAdder R1(S,Cout,A,B,Cin);

initial
begin
   A=4'b0; B=4'b1; Cin=1'b1;
   #100;
   A=4'b1; B=4'b1; Cin=1'b1;
   #100;
   A=4'b0; B=4'b0; Cin=1'b0;
   #100;
   A=4'b1; B=4'b0; Cin=1'b0;
   #100;
   A=4'b1; B=4'b1; Cin=1'b0;
end
endmodule
   





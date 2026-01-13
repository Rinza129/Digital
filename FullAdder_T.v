module HalfAdder(S,C,A,B);
input A,B;
output S,C;
xor(S,A,B);
and(C,A,B);
endmodule

module FullAdder(S,Cout,A,B,Cin);
input A,B,Cin;
output S,Cout;
wire C1,C2,S1;
HalfAdder ha1(S1,C1,A,B);
HalfAdder ha2(S,C2,S1,Cin);
or(Cout,C1,C2);
endmodule

module TB_FA();
reg A,B,Cin;
wire S,Cout;

FullAdder F1(S,Cout,A,B,Cin);

initial
begin
     A=1'b0; B=1'b0; Cin=1'b0;
     #100;
     A=1'b1; B=1'b0; Cin=1'b1;
     #100;
     A=1'b0; B=1'b1; Cin=1'b1;
     #100;
     A=1'b1; B=1'b1; Cin=1'b1;
     
end
endmodule




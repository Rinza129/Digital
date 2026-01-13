module JK_flipflop(Q,Qc,J,K,Clk);

input J,K,Clk;
output reg Q,Qc;

always@(posedge Clk)

begin
    case({J,K})
        2'b00 :begin Q<=Q; Qc<=Qc; end
        2'b01 :begin Q<=0; Qc<=1; end
        2'b10 :begin Q<=1; Qc<=0; end
        2'b11 :begin Q<=~Q; Qc<=~Qc; end
     endcase
end

endmodule


module Datapath (
    clk,data_in,Lda,Ldb,sel1,sel2,selin,lt,gt,eq
);
    input clk,Lda,Ldb,sel1,sel2,selin;
    output lt,gt,eq;
    input [15:0] data_in;
    wire [15:0] X,Y,Subout,Bus,Aout,Bout;

    MUX MUXIN (.in1(data_in),.in2(Subout),.sel(selin),.dout(Bus));
    PIPO1 A (.clk(clk),.ld(Lda),.din(Bus),.dout(Aout));
    PIPO1 B (.clk(clk),.ld(Ldb),.din(Bus),.dout(Bout));
    SUB Sub (.a(X),.b(Y),.dout(Subout));
    CMPR compare (.a(Aout),.b(Bout),.lt(lt),.gt(gt),.eq(eq));
    MUX MUXA (.in1(Aout),.in2(Bout),.sel(sel1),.dout(X));
    MUX MUXB (.in1(Bout),.in2(Aout),.sel(sel2),.dout(Y));

endmodule

module PIPO1 (
    din,dout,ld,clk
);
    input [15:0] din;
    output reg [15:0]dout;
    input ld,clk; 
    always @(posedge clk ) begin
        if (ld) begin
            dout <= din;
        end
    end
endmodule

module SUB (
    a,b,dout
);
    input [15:0] a, b;
    output [15:0] dout;
    assign dout = a - b;
endmodule

module CMPR (
    a,b,lt,gt,eq
);
    input [15:0] a,b;
    output lt,gt,eq;
    assign lt = (a < b);
    assign eq = (a == b);
    assign gt = (a > b);
endmodule

module MUX (
    in1,in2,sel,dout
);
    input [15:0] in1,in2;
    input sel;
    output [15:0] dout;
    assign dout = sel ? in2 : in1;
endmodule

module GCD_tb ;
    reg [15:0] data_in ;
    reg clk,start;
    wire done;
    reg [15:0] A,B ;
    Datapath DP (.clk(clk),.data_in(data_in),.Lda(Lda),.Ldb(Ldb),.sel1(sel1),.sel2(sel2),.selin(selin),.lt(lt),.gt(gt),.eq(eq));
    Controller CNTRL (.clk(clk),.start(start),.done(done),.lt(lt),.gt(gt),.eq(eq),.Lda(Lda),.Ldb(Ldb),.sel1(sel1),.sel2(sel2),.selin(selin)); 

    initial begin
        clk = 0;
        start = 0;
        data_in = 0;
        #3 start = 1;
        #10 start = 0;
        #1000 $finish;
    end

    always #5 clk = ~clk;

    initial begin
        @(negedge clk) data_in = 143;
        @(negedge clk) data_in = 78;
    end

    initial begin
        $monitor(
"t=%0t st=%0d X=%d Y=%d Sub=%d A=%d B=%d sel1=%b sel2=%b",
$time,
CNTRL.state,
DP.X,
DP.Y,
DP.Subout,
DP.Aout,
DP.Bout,
sel1,
sel2
);
        $dumpfile("GCD.vcd");
        $dumpvars(0,GCD_tb);
    end
endmodule
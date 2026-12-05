/* lesson learned here s3 and s4 are not to be taken like s3 = lt state or s4 = gt but just as states where arithmetic happens bcz 
in my original design where i didn't include lt or gt checks in 2nd always block after subtration happens in one state let's say s3 
it stays in s3 for a while before next clock edge and ends up doing the wrong subtraction 
ex : s3 lt =1 a = 26 , b = 39 so b = b - a so * b = b-a = 13 but it is still in s3 even though gt =1 happend but in s3 ldb =1 
so it calculates b = b -a = 13 - 26 = ERROR */
module Controller (
    clk,start,done,lt,gt,eq,Lda,Ldb,sel1,sel2,selin
);
    input clk,start,lt,gt,eq;
    output reg done,Lda,Ldb,sel1,sel2,selin;
    reg [2:0] state;
    parameter s0 = 3'b000, s1 = 3'b001,s2 = 3'b010, s3 = 3'b011, s4 = 3'b100, s5 = 3'b101;
    initial state = 0;
    always @(posedge clk ) begin
        case (state)
            s0 : if (start) state <= s1;
            s1 : state <= s2;
            s2 : begin
                if (lt) state <= s3;
                else if (gt) state <= s4;
                else if (eq) state <= s5;
            end                  
            s3 : begin
                if (lt) state <= s3;
                else if (gt) state <= s4;
                else if (eq) state <= s5;
            end
            s4 : begin
                if (lt) state <= s3;
                else if (gt) state <= s4;
                else if (eq) state <= s5;
            end
            s5 : state <= s5;
            default: state <= s0;
        endcase
    end

    always @(*) begin
        Lda = 0; done =0; Ldb =0; sel1 =0; sel2 = 0; selin = 1;
        case (state)
            s0 : begin done =0; end
            s1 : begin Lda = 1; selin =0; end
            s2 : begin Ldb = 1; selin = 0; end
            s3 : begin 
                if (lt) begin 
                    sel1 = 1 ; sel2 = 1;Ldb =1; 
                    end
                else if (gt) begin
                    sel1 = 0 ; sel2 = 0;Lda =1;
                end 
                else if (eq) begin done =1 ; end
            end
            s4 : begin
                if (gt) begin 
                    sel1 = 0 ; sel2 = 0;Lda =1; 
                    end
                else if (lt) begin
                    sel1 = 1 ; sel2 = 1;Ldb =1;
                end 
                else if (eq) begin done =1 ; end
                end          
            s5 : begin done = 1; end
        endcase
    end
endmodule

`default_nettype none
`timescale 1ns/1ns

/*****************************************************************************/
/**                                                                         **/
/** File: silly_mixer.v                                                     **/
/**                                                                         **/
/** Project: For Tiny Tapout shake out                                      **/
/**                                                                         **/
/** Produced by: James Buchanan                                             **/
/**                                                                         **/
/** Date of creation: 2/24/2026                                             **/
/**                                                                         **/
/** Dependent Files:                                                        **/
/**                                                                         **/
/*****************************************************************************/

// Description: Using 4 bit values and 3 bit weighted value coefficant, these valuers are
// mixed by using the Result = A1 * Gain1 + B1 * Gain2 relationship.



module silly_mixer ( 
    input clk,
    input rst_n,
    input [7:0] ui_in,
    input [7:0] uio_in,
    output [7:0] uo_out 
    );
 

    wire reset = ! rst_n;

    reg [7:0] OutputBuff;
    reg [3:0] AinBuff;
    reg [3:0] BinBuff;
    reg [2:0] G1inBuff;
    reg [2:0] G2inBuff;
    reg [1:0] StartStop;

    assign uo_out       = OutputBuff;
    assign AinBuff      = ui_in[3:0];
    assign BinBuff      = ui_in[7:4];
    assign G1inBuff     = uio_in[7:5];
    assign G2inBuff     = uio_in[4:2];
    assign StartStop    = uio_in[1:0];

    reg [3:0] A1;
    reg [3:0] B1;
    reg [2:0] G1;
    reg [2:0] G2;
    reg [8:0] Result;



always @(posedge clk) begin
    if(reset) begin
	    A1 <= 0;
            B1 <= 0;
            G1 <= 0;
            G2 <= 0;
            OutputBuff <= 0;
            Result <= 0;
    end
    if (StartStop == 0) begin
            A1 <= 0;
            B1 <= 0;
            G1 <= 0;
            G2 <= 0;
            OutputBuff <= 0;
            Result <= 0;
    end else begin
            A1 <= AinBuff;
            B1 <= BinBuff;
            G1 <= G1inBuff;
            G2 <= G2inBuff;

            Result <= A1 * G1 + B1 * G2;

            OutputBuff <= Result[7:0];
        
    end
end


initial begin
	$dumpfile("dump_silly_mixer.vcd");
	$dumpvars(1, silly_mixer);
end

endmodule

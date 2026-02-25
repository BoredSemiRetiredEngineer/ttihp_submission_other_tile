

// Testbench for Silly Project Stuff


module testbench;
    

    // Connections

    reg clk;
    reg rst_n;
    reg [7:0] ui_in;
    reg [7:0] uio_in;
    wire [7:0] uo_out;

    silly_mixer silly_mixer(.clk(clk), .rst_n(rst_n), .ui_in(ui_in), .uio_in(uio_in), .uo_out(uo_out));

    initial 
        clk = 0;
     
    always
        #5 clk = ~clk;
    
    initial begin
        $dumpfile("tb_waveform.vcd");
        $dumpvars(0,testbench);
        #1 rst_n = 0;
        #5 uio_in = 8'b0010_0100; // stopped
        #10 ui_in = 8'b0010_0010;
        #20 ui_in = 8'b1000_1000;
        #30 rst_n = 1;
        #40 ui_in = 8'b0100_0100;
        #50 uio_in = 8'b0010_0101; //Start
        #100 uio_in = 8'b0000_0000; //Stop

        #200 $finish;


    end
    initial begin
    $monitor("clk = %b, rst_n = %b , A1 = %b, B1 = %b, G1 = %b , G2 = %b, StartStop = %b ==>, uo_out = %h  ", clk, rst_n, ui_in[3:0],
     ui_in[7:4], uio_in[4:2], uio_in[7:5], uio_in[1:0], uo_out);
    end

endmodule

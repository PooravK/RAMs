`timescale 1ns/1ps

module tb_d_reg_we();
    reg clk;
    reg clear;
    reg we;
    reg [7:0]data_in;
    wire [7:0]data_out;

    d_reg_we uut (
        .clk(clk),
        .we(we),
        .clear(clear),
        .data_in(data_in),
        .data_out(data_out)
        );

        initial clk = 1'b0;

        always #5 clk = ~clk;

        initial begin
            $dumpfile("waveform.vcd");
            $dumpvars(0, tb_d_reg_we);

            clear = 1'b1;
            data_in = 8'b01111110;
            we = 1'b0;
            #20;

            clear = 1'b0;
            data_in = 8'b01010101;
            #20;

            we = 1'b1;
            data_in = 8'b11111111;
            #10;

            data_in = 8'b10000001;
            #10;

            we = 1'b0;
            data_in = 8'b00000000;
            #10;

            clear = 1'b1;
            #20;
            $finish;
        end
endmodule;
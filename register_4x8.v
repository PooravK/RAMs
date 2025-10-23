module register_4x8(
    input clk, clear, wr_en, addr,
    input [7:0]data_in,
    output reg [7:0]data_out
    );

    reg [3:0]reg_file[7:0]

    always @(posedge clk or posedge clear)begin
        if (clear)begin
            reg_file <= 0;
        end else begin
        end
    end
endmodule
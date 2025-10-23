module register_4x8(
    input clk, clear, we,
    input [1:0]addr,
    input [7:0]data_in,
    output [7:0]data_out
    );

    reg [7:0]reg_file[3:0];

    always @(posedge clk or posedge clear)begin
        if (clear)begin
            reg_file[3] <= 0;
            reg_file[2] <= 0;
            reg_file[1] <= 0;
            reg_file[0] <= 0;
        end else begin
            if (we)begin
                reg_file[addr] <= data_in;
            end
        end
    end

    assign data_out = reg_file[addr];

endmodule
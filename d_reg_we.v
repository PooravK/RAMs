module d_reg_we(
    input clk, clear, we,
    input [7:0]data_in,
    output reg [7:0]data_out
    );

    always@(posedge clk or posedge clear)begin
        if (clear)begin
            data_out <= 0;
        end else begin
            if (we)begin
                data_out <= data_in;
            end else begin
                data_out <= data_out;
            end
        end
    end 
endmodule
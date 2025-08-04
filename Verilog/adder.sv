module adder(
    input wire clk,
    input wire rst_n,
    input wire [3:0] a,
    input wire [3:0] b,
    output reg [3:0] sum
);

wire [3:0] sum_next;

assign sum_next = a + b;

always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
        sum <= 0;
    end 
    else begin
        sum <= sum_next;
    end
end
endmodule

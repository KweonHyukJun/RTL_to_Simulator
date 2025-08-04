module top;

  logic clk = 0;
  logic rst_n = 0;
  logic [3:0] a = 0;
  logic [3:0] b = 0;
  logic [3:0] sum;

  // DUT instantiation
  adder dut (
    .clk(clk),
    .rst_n(rst_n),
    .a(a),
    .b(b),
    .sum(sum)
  );

  // Clock generation
  always #5 clk = ~clk;

  // Exported function to be called from C++
  export "DPI-C" function sv_set_inputs;

  function void sv_set_inputs(input int in_a, input int in_b);
    a = in_a[3:0];
    b = in_b[3:0];
    $display("[SV] Inputs set by C++: a = %0d, b = %0d", a, b);
  endfunction

  // C++-imported function to trigger logic
  import "DPI-C" function void call_from_cpp;

  initial begin
    $display("[SV] Starting simulation...");
    #3;
    rst_n = 1;  // Release reset
    #7;
    call_from_cpp();  // C++ sets inputs here
    #10;
    $display("[SV] Adder output (sum): %0d", sum);
    #10;
    $finish;
  end

endmodule

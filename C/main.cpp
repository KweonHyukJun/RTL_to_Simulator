#include <iostream>

// Declare the SV function we want to call
extern "C" void sv_set_inputs(int in_a, int in_b);

// Entry point that SV calls
extern "C" void call_from_cpp() {
    std::cout << "[C++] Setting inputs from C++..." << std::endl;
    sv_set_inputs(7, 9);  // Set a = 7, b = 9
}

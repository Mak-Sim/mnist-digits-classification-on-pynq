`timescale 1ns / 1ps

//////////////////////////////////////////////////////////////////////////////////
// ARGMAX function
// This code finds index of max element of 10 input values,
//////////////////////////////////////////////////////////////////////////////////

module argmax#( 
    parameter int DIN_BITS = 24, // bit depth of input values
    parameter int DOUT_BITS = 8,
    parameter int HEIGHT = 10    // number of output neurons 
)( 
//    input logic clk, //clock
//    input logic reset, // reset 
    input logic  [DIN_BITS - 1 : 0] result_layer [0 : HEIGHT - 1], // input 10 elements from full connected layer
    output logic [DOUT_BITS - 1 : 0] max_ind // predicted digit
);   
                 
// Internal signal              
logic [DIN_BITS - 1 : 0] max_val;      
            
always_comb begin
    max_val = result_layer[0];
    max_ind = 0;
    for (int i = 1; i < HEIGHT; i++) begin
        if (signed'(result_layer[i]) > signed'(max_val)) begin
            max_val = result_layer[i];
            max_ind = i;
        end
    end
end
                 
endmodule
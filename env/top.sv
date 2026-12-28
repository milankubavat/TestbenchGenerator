module top;
   `include "uvm_macros.svh"
   import uvm_pkg::*;
   import env_pkg::*;
   import test_pkg::*;

   initial begin
      run_test();
   end
endmodule

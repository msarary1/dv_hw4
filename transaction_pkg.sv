`timescale 1ns/1ps

package transaction_pkg;

class Transaction;

  rand bit [15:0] address;
  rand bit [7:0]  data_in;

  bit write;
  bit read;

  logic [8:0] data_out;
  logic [8:0] expected_data;

  static int error = 0;

  // Custom constructor
  function new();
    if (!this.randomize()) begin
      $display("[%0t] RANDOMIZATION FAILED", $time);
    end

    write = 1'b0;
    read  = 1'b0;

    data_out = '0;

    // Even parity bit + original 8-bit data
    expected_data = {^data_in, data_in};
  endfunction

  // Print data_out with time
  function void print_data_out();
    $display("[%0t] DATA_OUT = %0h", $time, data_out);
  endfunction

  // Static function to print total errors
  static function void print_error();
    $display("[%0t] TOTAL ERRORS = %0d", $time, error);
  endfunction

  // Check expected_data with data_out
  function void check_data();
    if (expected_data !== data_out) begin
      error++;
      $display("[%0t] ERROR: address=%0h data_in=%0h expected=%0h actual=%0h",
               $time, address, data_in, expected_data, data_out);
    end
    else begin
      $display("[%0t] PASS: address=%0h data_in=%0h expected=%0h actual=%0h",
               $time, address, data_in, expected_data, data_out);
    end
  endfunction

  // Deep copy function
  function Transaction deep_copy();
    Transaction copied_tr;

    copied_tr = new();

    copied_tr.address       = this.address;
    copied_tr.data_in       = this.data_in;
    copied_tr.write         = this.write;
    copied_tr.read          = this.read;
    copied_tr.data_out      = this.data_out;
    copied_tr.expected_data = this.expected_data;

    return copied_tr;
  endfunction

endclass

endpackage

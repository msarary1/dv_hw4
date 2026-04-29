`timescale 1ns/1ps

interface mem_if(input logic clk);

  logic write;
  logic read;

  logic [7:0]  data_in;
  logic [15:0] address;
  logic [8:0]  data_out;

  // Clocking block for testbench only
  clocking cb @(posedge clk);
    default input #0 output #1;

    output write;
    output read;
    output data_in;
    output address;

    input data_out;
  endclocking

  // Checker: read and write must not be active together
  always @(posedge clk) begin
    if (!$isunknown({read, write})) begin
    assert (!(read && write))
      else $error("[%0t] INTERFACE ERROR: read and write are active at the same time", $time);
    end
  end

  // Modport for DUT only
  // Do NOT put clocking block here
  modport DUT (
    input  clk,
    input  write,
    input  read,
    input  data_in,
    input  address,
    output data_out
  );

endinterface

`timescale 1ns/1ps

module top;

  logic clk;

  // 10 MHz clock
  // Frequency = 10 MHz
  // Period = 1 / 10 MHz = 100 ns
  // Half-period = 50 ns
  initial begin
    clk = 1'b0;
    forever #50 clk = ~clk;
  end

  // Interface instance
  mem_if mem_bus(clk);

  // DUT instance
  my_mem dut(mem_bus);

  // Program block instance
  test tb(mem_bus);

  // Waveform dump
  initial begin
  $dumpfile("hw4_wave.fsdb");
  $dumpvars(0);
end
endmodule

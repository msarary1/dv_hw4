`timescale 1ns/1ps

program automatic test(mem_if vif);

  import transaction_pkg::*;

  parameter int NUM_TRANS = 10;

  Transaction gen_q[$];
  Transaction exp_q[$];
  Transaction out_q[$];

  event gen_item_e;
  event exp_item_e;
  event out_item_e;
  event read_done_e;

  initial begin
    initialize();

    fork
      generator();
      driver();
      monitor();
      checker();
    join

    Transaction::print_error();

    repeat (2) @(vif.cb);

    $finish;
  end

  // Initialize DUT inputs using clocking block
  task automatic initialize();
    vif.cb.write   <= 1'b0;
    vif.cb.read    <= 1'b0;
    vif.cb.data_in <= '0;
    vif.cb.address <= '0;

    repeat (2) @(vif.cb);
  endtask

  // Generate transactions and push them into queue
  task automatic generator();
    Transaction tr;

    for (int i = 0; i < NUM_TRANS; i++) begin
      tr = new();

      tr.write = 1'b1;
      tr.read  = 1'b0;
      tr.expected_data = {^tr.data_in, tr.data_in};

      gen_q.push_back(tr.deep_copy());

      $display("[%0t] GENERATOR: address=%0h data_in=%0h expected=%0h",
               $time, tr.address, tr.data_in, tr.expected_data);

      -> gen_item_e;
    end
  endtask

  // Drive transactions to DUT using clocking block
  task automatic driver();
    Transaction tr;

    for (int i = 0; i < NUM_TRANS; i++) begin

      while (gen_q.size() == 0) begin
        @gen_item_e;
      end

      tr = gen_q.pop_front();

      // Write transaction
      @(vif.cb);
      vif.cb.address <= tr.address;
      vif.cb.data_in <= tr.data_in;
      vif.cb.write   <= 1'b1;
      vif.cb.read    <= 1'b0;

      $display("[%0t] DRIVER WRITE: address=%0h data_in=%0h",
               $time, tr.address, tr.data_in);

      // Next clock: write is sampled by DUT, then prepare read
      @(vif.cb);
      vif.cb.write   <= 1'b0;
      vif.cb.read    <= 1'b1;
      vif.cb.address <= tr.address;
      vif.cb.data_in <= '0;

      exp_q.push_back(tr.deep_copy());
      -> exp_item_e;

      $display("[%0t] DRIVER READ: address=%0h",
               $time, tr.address);

      // Next clock: read is sampled by DUT
      @(vif.cb);
      -> read_done_e;

      vif.cb.write   <= 1'b0;
      vif.cb.read    <= 1'b0;
      vif.cb.address <= '0;
      vif.cb.data_in <= '0;
    end
  endtask

  // Monitor output and push result into output queue
  task automatic monitor();
    Transaction tr;

    for (int i = 0; i < NUM_TRANS; i++) begin
      @read_done_e;

      tr = new();
      tr.data_out = vif.cb.data_out;

      out_q.push_back(tr.deep_copy());

      $display("[%0t] MONITOR: data_out=%0h",
               $time, tr.data_out);

      tr.print_data_out();

      -> out_item_e;
    end
  endtask

  // Checker task
  task automatic checker();
    Transaction exp_tr;
    Transaction out_tr;
    Transaction check_tr;

    for (int i = 0; i < NUM_TRANS; i++) begin

      while (exp_q.size() == 0) begin
        @exp_item_e;
      end

      exp_tr = exp_q.pop_front();

      while (out_q.size() == 0) begin
        @out_item_e;
      end

      out_tr = out_q.pop_front();

      check_tr = exp_tr.deep_copy();
      check_tr.data_out = out_tr.data_out;

      check_tr.check_data();
    end
  endtask

endprogram

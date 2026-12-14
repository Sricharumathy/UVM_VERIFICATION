class fa_scoreboard extends uvm_scoreboard;
  `uvm_component_utils(fa_scoreboard)
  uvm_analysis_imp#(transaction, fa_scoreboard) scb_export;
  bit expected_sum, expected_carry;
  int pass_cnt = 0;
  int fail_cnt = 0;

  function new(string name, uvm_component parent);
    super.new(name, parent);
    scb_export = new("scb_export", this);
  endfunction

  function void write(transaction tx);
    expected_sum   = tx.a ^ tx.b ^ tx.c;
    expected_carry = (tx.a & tx.b) | (tx.b & tx.c) | (tx.c & tx.a);

    if((tx.sum == expected_sum) && (tx.carry == expected_carry)) begin
      pass_cnt++;
      `uvm_info("SCB", $sformatf("PASS: a=%b b=%b c=%b sum=%b carry=%b",
                tx.a, tx.b, tx.c, tx.sum, tx.carry), UVM_MEDIUM)
    end
    else begin
      fail_cnt++;
      `uvm_error("SCB", $sformatf("FAIL: a=%b b=%b c=%b | Actual sum=%b carry=%b | Expected sum=%b carry=%b",
                 tx.a, tx.b, tx.c, tx.sum, tx.carry, expected_sum, expected_carry))
    end
  endfunction

  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("SCB", $sformatf("Total Passed = %0d, Total Failed = %0d",
              pass_cnt, fail_cnt), UVM_NONE)
  endfunction
endclass

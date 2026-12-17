class dffscoreboard extends uvm_scoreboard;
  `uvm_component_utils(dffscoreboard)
  uvm_analysis_imp #(sequenceitem,dffscoreboard) scb_export;
  bit expected_Q;
  int pass_cnt=0;
  int fail_cnt=0;
  
  function new(string name="dffscoreboard",uvm_component parent=null);
    super.new(name,parent);
    scb_export=new("scb_export",this);
  endfunction
  
  function void write(sequenceitem seq);
    if(seq.rst)
      expected_Q=0;
    else
      expected_Q=seq.d;
    
    if(expected_Q==seq.q) begin
      pass_cnt++;
      `uvm_info("SCB",$sformatf("[PASS] rst=%b,d=%b,q=%b|expected_Q=%b",seq.rst,seq.d,seq.q,expected_Q),UVM_MEDIUM)
    end
    else begin
      fail_cnt++;
      `uvm_error("SCB",$sformatf("[FAIL] rst=%b,d=%b,q=%b|expected_Q=%b",seq.rst,seq.d,seq.q,expected_Q))
    end
  endfunction
 
  function void report_phase(uvm_phase phase);
    super.report_phase(phase);
    `uvm_info("Report",$sformatf("Total passed=%0d and Total failed=%0d",pass_cnt,fail_cnt),UVM_NONE)
  endfunction
endclass
      
    
  

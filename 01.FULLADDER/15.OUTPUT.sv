[2026-12-14 08:18:00 UTC] xrun -Q -unbuffered '-timescale' '1ns/1ns' '-sysv' '-access' '+rw' '-coverage' 'all' -uvmnocdnsextra -uvmhome $UVM_HOME $UVM_HOME/src/uvm_macros.svh design.sv testbench.sv  
TOOL:	xrun	25.03-s001: Started on Dec 14, 2026 at 03:18:01 EST
xrun: 25.03-s001: (c) Copyright 1995-2025 Cadence Design Systems, Inc.
	Top level design units:
		uvm_pkg
		fa_pkg
		tb_top
xmelab: *W,COVDCL: By default expression coverage is scored only for Verilog logical operators (|| and &&) and VHDL logical operators (OR, AND, NOR, and NAND), and is scored only in condition expressions. To score coverage for other operators and for expressions in other statements, use the "set_expr_coverable_operators" and "set_expr_coverable_statements" coverage configuration file commands with suitable options at elaboration.
xmelab: *W,CGPIDF: Covergroup "per_instance" option , by default, is set as 0.
xmelab: *N,COVCGN: Coverage configuration file command "set_covergroup -new_instance_reporting" can be specified to improve the scoping and naming of covergroup instances. It may be noted that subsequent merging of a coverage database saved with this command and a coverage database saved without this command is not allowed.
Loading snapshot worklib.tb_top:sv .................... Done
SVSEED default: 1
xcelium> source /xcelium25.03/tools/xcelium/files/xmsimrc
xcelium> source /xcelium25.03/tools//methodology/UVM/CDNS-1.2/sv/files/tcl/uvm_sim.tcl
xcelium> run
UVM_INFO /xcelium25.03/tools/methodology/UVM/CDNS-1.2/sv/src/base/uvm_root.svh(412) @ 0: reporter [UVM/RELNOTES] 
----------------------------------------------------------------
CDNS-UVM-1.2 (25.03-s001)
(C) 2007-2014 Mentor Graphics Corporation
(C) 2007-2014 Cadence Design Systems, Inc.
(C) 2006-2014 Synopsys, Inc.
(C) 2011-2013 Cypress Semiconductor Corp.
(C) 2013-2014 NVIDIA Corporation
----------------------------------------------------------------

  ***********       IMPORTANT RELEASE NOTES         ************

  You are using a version of the UVM library that has been compiled
  with `UVM_NO_DEPRECATED undefined.
  See http://www.eda.org/svdb/view.php?id=3313 for more details.

  You are using a version of the UVM library that has been compiled
  with `UVM_OBJECT_DO_NOT_NEED_CONSTRUCTOR undefined.
  See http://www.eda.org/svdb/view.php?id=3770 for more details.

      (Specify +UVM_NO_RELNOTES to turn off this notice)

UVM_INFO @ 0: reporter [RNTST] Running test fa_test...
UVM_INFO test.sv(22) @ 0: uvm_test_top [ELAB] End of elaboration completed
UVM_INFO /xcelium25.03/tools/methodology/UVM/CDNS-1.2/sv/src/base/uvm_root.svh(605) @ 0: reporter [UVMTOP] UVM testbench topology:
--------------------------------------------------------------
Name                       Type                    Size  Value
--------------------------------------------------------------
uvm_test_top               fa_test                 -     @1582
  env                      fa_env                  -     @1645
    Cg                     fa_coverage             -     @1791
      analysis_imp         uvm_analysis_imp        -     @1841
    agent                  fa_agent                -     @1677
      drvr                 fa_driver               -     @2528
        rsp_port           uvm_analysis_port       -     @2628
        seq_item_port      uvm_seq_item_pull_port  -     @2578
      mon                  fa_monitor              -     @2659
        mon_ap             uvm_analysis_port       -     @2709
      seqr                 fa_sequencer            -     @1875
        rsp_export         uvm_analysis_export     -     @1937
        seq_item_export    uvm_seq_item_pull_imp   -     @2497
        arbitration_queue  array                   0     -    
        lock_queue         array                   0     -    
        num_last_reqs      integral                32    'd1  
        num_last_rsps      integral                32    'd1  
    scb                    fa_scoreboard           -     @1708
      scb_export           uvm_analysis_imp        -     @1758
--------------------------------------------------------------

UVM_INFO scoreboard.sv(20) @ 6: uvm_test_top.env.scb [SCB] PASS: a=1 b=1 c=0 sum=0 carry=1
UVM_INFO scoreboard.sv(20) @ 16: uvm_test_top.env.scb [SCB] PASS: a=1 b=0 c=1 sum=0 carry=1
UVM_INFO scoreboard.sv(20) @ 26: uvm_test_top.env.scb [SCB] PASS: a=1 b=0 c=1 sum=0 carry=1
UVM_INFO scoreboard.sv(20) @ 36: uvm_test_top.env.scb [SCB] PASS: a=1 b=1 c=0 sum=0 carry=1
UVM_INFO scoreboard.sv(20) @ 46: uvm_test_top.env.scb [SCB] PASS: a=0 b=0 c=0 sum=0 carry=0
UVM_INFO scoreboard.sv(20) @ 56: uvm_test_top.env.scb [SCB] PASS: a=1 b=1 c=1 sum=1 carry=1
UVM_INFO scoreboard.sv(20) @ 66: uvm_test_top.env.scb [SCB] PASS: a=1 b=0 c=1 sum=0 carry=1
UVM_INFO scoreboard.sv(20) @ 76: uvm_test_top.env.scb [SCB] PASS: a=0 b=1 c=1 sum=0 carry=1
UVM_INFO scoreboard.sv(20) @ 86: uvm_test_top.env.scb [SCB] PASS: a=0 b=1 c=1 sum=0 carry=1
UVM_INFO scoreboard.sv(20) @ 96: uvm_test_top.env.scb [SCB] PASS: a=0 b=1 c=1 sum=0 carry=1
UVM_INFO /xcelium25.03/tools/methodology/UVM/CDNS-1.2/sv/src/base/uvm_objection.svh(1271) @ 105: reporter [TEST_DONE] 'run' phase is ready to proceed to the 'extract' phase
UVM_INFO coverage.sv(34) @ 105: uvm_test_top.env.Cg [COVERAGE] Functional Coverage = 90.62%
UVM_INFO scoreboard.sv(32) @ 105: uvm_test_top.env.scb [SCB] Total Passed = 10, Total Failed = 0
UVM_INFO test.sv(30) @ 105: uvm_test_top [FINAL] Simulation finished
UVM_INFO /xcelium25.03/tools/methodology/UVM/CDNS-1.2/sv/src/base/uvm_report_server.svh(851) @ 105: reporter [UVM/REPORT/SERVER] 
--- UVM Report Summary ---

** Report counts by severity
UVM_INFO :   18
UVM_WARNING :    0
UVM_ERROR :    0
UVM_FATAL :    0
** Report counts by id
[COVERAGE]     1
[ELAB]     1
[FINAL]     1
[RNTST]     1
[SCB]    11
[TEST_DONE]     1
[UVM/RELNOTES]     1
[UVMTOP]     1

Simulation complete via $finish(1) at time 105 NS + 59
/xcelium25.03/tools/methodology/UVM/CDNS-1.2/sv/src/base/uvm_root.svh:543     $finish;
xcelium> exit
xmsim: *N,COVCGN: Coverage configuration file command "set_covergroup -new_instance_reporting" can be specified to improve the scoping and naming of covergroup instances. It may be noted that subsequent merging of a coverage database saved with this command and a coverage database saved without this command is not allowed.
xmsim: *W,CGPIZE: Instance coverage for covergroup instance "fa_cg" will not be dumped to database as per_instance option value is set to 0:./coverage.sv, 5.
xmsim: *W,CGPIZE: Instance coverage for covergroup instance "fa_cg" will not be dumped to database as per_instance option value is set to 0:./coverage.sv, 5.

coverage setup:
  workdir  :  ./cov_work
  dutinst  :  tb_top(tb_top)
  scope    :  scope
  testname :  test

coverage files:
  model(design data) :  ./cov_work/scope/icc_0e0f7d9a_29a0885a.ucm
  data               :  ./cov_work/scope/test/icc_0e0f7d9a_29a0885a.ucd
TOOL:	xrun	25.03-s001: Exiting on Dec 14, 2026 at 03:18:09 EST  (total: 00:00:08)
Done

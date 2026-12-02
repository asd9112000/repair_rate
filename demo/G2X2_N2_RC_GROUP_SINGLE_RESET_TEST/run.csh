#!/bin/tcsh -f
source /cad/synopsys/CIC/vcs.cshrc 2023.12
source /cad/synopsys/CIC/verdi.cshrc
which vcs
which verdi
which nWave
vcs -ID
verdi -version
vcs -full64 -sverilog -timescale=1ns/1ps -debug_access+all +memcbk -top tb_single_reset_test -f sources.f tb_single_reset_test.sv -P "$VERDI_HOME/share/PLI/VCS/LINUX64/novas.tab" "$VERDI_HOME/share/PLI/VCS/LINUX64/pli.a" -o simv -l compile.log
if ($status != 0) exit 1
./simv -l simulation.log
if ($status != 0) exit 2

grep -q "SINGLE_RESET_TEST PASS" simulation.log
if ($status != 0) exit 3

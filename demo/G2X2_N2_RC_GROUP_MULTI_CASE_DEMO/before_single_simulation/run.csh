#!/bin/tcsh -f
set demo_args=($argv)
set argv=()
source /cad/synopsys/CIC/vcs.cshrc 2023.12
source /cad/synopsys/CIC/verdi.cshrc
which vcs
which verdi
which nWave
vcs -ID
verdi -version
vcs -full64 -sverilog -timescale=1ns/1ps -debug_access+all +memcbk -top tb_multi_case_demo -f sources.f tb_multi_case_demo.sv -P "$VERDI_HOME/share/PLI/VCS/LINUX64/novas.tab" "$VERDI_HOME/share/PLI/VCS/LINUX64/pli.a" -o simv -l compile.log
if ($status != 0) exit 1
./simv -l simulation.log $demo_args
if ($status != 0) exit 2
# Some VCS $fatal paths return zero: require the explicit terminal success marker.
grep -Eq 'MULTI_CASE_DEMO PASS cases=(1|5) protocol/reset/XZ/coverage checks=PASS' simulation.log
if ($status != 0) exit 3

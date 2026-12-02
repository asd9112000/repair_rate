#!/bin/tcsh -f
# Run from a fresh directory containing TB, sources.f, snapshots.mem and this script.
source /cad/synopsys/CIC/vcs.cshrc 2023.12
source /cad/synopsys/CIC/verdi.cshrc
vcs -full64 -sverilog -timescale=1ns/1ps -debug_access+all +memcbk -top tb_multi_case_demo -f sources.f tb_multi_case_demo.sv -P "$VERDI_HOME/share/PLI/VCS/LINUX64/novas.tab" "$VERDI_HOME/share/PLI/VCS/LINUX64/pli.a" -o simv -l compile.log
if ($status != 0) exit 1
set failed_runs=0
foreach case_id (1 2 3 4 5)
  if (-e case_$case_id) exit 4
  mkdir case_$case_id
  cp snapshots.mem case_$case_id/
  cd case_$case_id
  ../simv +CASE_ID=$case_id -l simulation.log > runner.log
  grep -q 'MULTI_CASE_DEMO PASS cases=1' simulation.log
  if ($status != 0) @ failed_runs++
  cd ..
end
echo "independent_cases=5 failed_checks=$failed_runs"
if ($failed_runs != 0) exit 3

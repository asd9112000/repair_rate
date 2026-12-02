#!/bin/tcsh -f
source /cad/synopsys/CIC/vcs.cshrc 2023.12
source /cad/synopsys/CIC/verdi.cshrc
source /cad/synopsys/CIC/synthesis.cshrc
source /cad/synopsys/CIC/fc.cshrc
source /cad/synopsys/CIC/primetime.cshrc
source /cad/cadence/CIC/innovus.cshrc
which vcs
which verdi
which nWave
vcs -ID
verdi -version
vcs -full64 -sverilog -timescale=1ns/1ps -debug_access+all -top tb_group_demo -f sources.f tb_group_demo.sv -P "$VERDI_HOME/share/PLI/VCS/LINUX64/novas.tab" "$VERDI_HOME/share/PLI/VCS/LINUX64/pli.a" -o simv -l compile.log
if ($status != 0) exit 1
./simv -l simulation.log
if ($status != 0) exit 2

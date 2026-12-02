# CA-LIVE GROUP：僅開始時 reset 一次

依要求，`tb_multi_case_demo.sv` 的 rst_ni 只在宣告時初始化為0，保持三個clock cycles後在第98行改成1；五組case迴圈內不再賦值或脈衝reset。production RTL未修改。修改前可完成五組、每組reset的完整TB/FSDB/log/README已保存於 `before_initial_reset_only/`。

## 最新實測結果

VCS V-2023.12 編譯成功；第一組四個SA正常完成（80–1380ns，repairable=1，commit=f）。第二組於1480ns開始等待新GROUP邊界，32 cycles後在2120ns仍為 ready=1、active_sa=3、frozen=f、commit=f，rst_ni一直為1；因此明確報 `GROUP_RESTART_BLOCKED`，`$fatal`停止，runner返回3。這是目前RTL無法在完成後無reset重用的證據，**不是五組通過**。本次尚未送第二組的fault/update，因為active SA仍停在SA3；TB保留合法active-SA protocol，沒有強制覆寫DUT內部狀態。

RTL依據：`dss_final/continuous_analysis_live/G2X2_N2_RC_GROUP_CA_LIVE/src/recam_dss_hyp02_static_global_live_state_core.sv:138`僅於state_q!=ST_READY處理update；183–185行完成後進入ST_READY；123–137行reset使其回到ST_WAIT_UPDATE。現有介面沒有group clear/start/restart。開始下一個獨立GROUP必須有正式的重新初始化／restart機制；本次只修改TB，未加入或假裝存在此硬體功能。上一組保留的高solution_ready不能當成下一組完成。

## 檔案與波形

- `multi_case_demo.fsdb`：最新、僅初始reset的波形，含第一組與第二組blocked階段。
- `simulation.log`、`runner.log`、`runner_exit.txt`：最新實際失敗診斷；runner以PASS marker防止VCS fatal返回0被誤判。
- `multi_case_demo_check.vcd`、`fsdb_readback.log`：最新FSDB成功讀回。
- `before_initial_reset_only/`：修改前的五組成功波形及完整來源/證據；勿與最新blocked結果混用。
- `case_data.csv`：仍是原本規劃五組的輸入資料；本次只執行第一組，`events.csv/results.csv`才是實際執行紀錄。
- `source_sha256.txt`、`sources.f`：當前使用的source closure及hash。VCS仍使用先前的pivot-register相容副本，diff與先前比較證據保留，不宣稱形式等價。

DUT top hash d2ddfeda78f9c3eaf6054a1c38ff2e50220bf5669f18928535bb4fbf6e6f29cf，HEAD 45a140f18326583a14673dada55d752a2d22bc98。原先五組case的受限synthetic state model、fault counts及packing細節見before_initial_reset_only/README.md；本次未改變fault model。

dump保留全部階層及MDA：`$fsdbDumpvars(0,tb_multi_case_demo,"+all")`、`$fsdbDumpMDA(0,tb_multi_case_demo)`，VCS `-debug_access+all +memcbk`。以 `demo_case_id` 找CASE1/CASE2，觀察 rst_ni、solution_ready_o、active_sa_o、sa_result_frozen_o、commit及 `dut.core.state_q`。最新波形第二組不能啟動是預期被揭露的限制。

在有display的session開啟：

```sh
cd /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO
tcsh -f -c 'source /cad/synopsys/CIC/verdi.cshrc; verdi -ssf multi_case_demo.fsdb'
```

重跑請將sources.f、run.csh、tb_multi_case_demo.sv複製到新空的run目錄，執行 `timeout 90s tcsh -f -c 'source ./run.csh' > runner.log 2>&1`。最新實測run路徑見 initial_reset_only_run_directory.txt；目前RTL的正確預期是runner返回3及GROUP_RESTART_BLOCKED，不能宣稱完整回歸成功。GUI未在本次重新啟動。

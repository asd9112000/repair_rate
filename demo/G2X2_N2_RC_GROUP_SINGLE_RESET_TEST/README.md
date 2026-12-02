# CA-LIVE GROUP：只送一次 reset 的重用測試

結論：一個初始 reset 足夠完成單一完整 GROUP（四個 SA）；完成後不 reset，不能開始下一個獨立 GROUP。solution_ready 維持高位表示上一組結果有效，不能把它當成下一組已完成。

測試 DUT 為 dss_final/continuous_analysis_live/G2X2_N2_RC_GROUP_CA_LIVE/src/recam_dss_hyp02_static_global_live_state_top.sv，hash d2ddfeda78f9c3eaf6054a1c38ff2e50220bf5669f18928535bb4fbf6e6f29cf。HEAD 45a140f18326583a14673dada55d752a2d22bc98，branch integration/date2026-directional-canonical-v1。

時序：rst_ni 初始為0，保持三個 cycles後只改為1，整個測試不再降低。第一組依序對SA0–3送單pivot snapshot，各SA row=10+SA、physical column=100+SA，其他flag為0；同時送update/test-done，等待每SA freeze與GROUP ready，確認repairable=1、commit=f。這是沿用既有受限synthetic snapshot，無實際raw-fault collector。

第一組完成後保存全部repair address/valid/type、config/pattern、candidate map。接著分別對SA0及終端active SA3送不同row=90/91、column=900/901的update/test-done，各觀察32cycles。兩次scan都未開始；ready=1、repairable=1、commit=f、frozen=f、activeSA=3及保存的結果均未改變。SINGLE_RESET_TEST PASS 表示測試成功確認此限制，不表示第二組運算成功。

原因：live_state_core.sv第138行僅在state_q!=ST_READY時處理更新；第183–185行決策後進入ST_READY，第123–137行只有reset將其帶回ST_WAIT_UPDATE。沒有另設group clear/restart input。第二個probe使用SA3是為了排除僅因SA編號不匹配而忽略事件的可能。

執行：獨立暫存run路徑見run_directory.txt，命令 timeout 60s tcsh -f -c 'source ./run.csh' > runner.log 2>&1。VCS V-2023.12編譯及模擬成功，simulation.log保存結果。sources.f/source_sha256.txt列實際closure及hash；沿用先前demo經比較的VCS相容pivot-register副本，未全面形式等價。未修改production RTL或原有demo。前後git status快照一致（新目錄在既有untracked demo/下）。

single_reset_test.fsdb已經fsdb2vcd讀回成功。demo_phase=1表示第一組；2表示無reset的SA0 probe；3表示無reset的SA3 probe；4表示測試結束。觀察rst_ni、state_update_i、state_sa_i、test_done_valid_i、scan_active_o、solution_ready_o、active_sa_o及final_repair_address_flat_o。

在有圖形display的session開啟：

```sh
cd /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_SINGLE_RESET_TEST
tcsh -f -c 'source /cad/synopsys/CIC/verdi.cshrc; verdi -ssf single_reset_test.fsdb'
```

本次結論專指此CA-LIVE top；不宣稱其他static或EARLY top具有相同重用protocol。若需求是在完成多組獨立GROUP間完全不reset，需要另行設計clear/restart protocol，並處理candidate、freeze及輸出狀態清除；本測試未更改該介面。


完整階層波形更新：TB 使用 `$fsdbDumpvars(0, tb_single_reset_test, "+all")` 與 `$fsdbDumpMDA(0, tb_single_reset_test)`；VCS 使用 `-debug_access+all +memcbk`。已重跑且通過原有檢查，並經 fsdb2vcd 核對 analyzer matrix/dictionaries、candidate store、selector 和 pivot arrays（full_hierarchy_check.txt）。原先的淺層 FSDB、TB、runner 和 logs 備份在 before_full_hierarchy/。新執行目錄見 full_hierarchy_run_directory.txt。請在 Verdi 重新開啟目前同名 FSDB，再展開 tb_single_reset_test.dut.analyzer 等 scope；不需要使用備份波形。

# G2X2 N2 RC GROUP：synthetic CAM-state update 波形

此 demo 使用方案 B：testbench 手工建立兩個可追溯、compact-prefix 的 pivot snapshots，模擬上游狀態更新；**不存在實際 CAM／collector RTL 在這條路徑中逐筆處理 fault**。`demo_address_valid`、`demo_fault_*` 只是 testbench 展示訊號，不是 DUT port。原 static demo 未修改。

## 版本、來源與架構

HEAD `45a140f18326583a14673dada55d752a2d22bc98`，branch `integration/date2026-directional-canonical-v1`。新 DUT 為 `dss_final/continuous_analysis_live/G2X2_N2_RC_GROUP_CA_LIVE/src/recam_dss_hyp02_static_global_live_state_top.sv`，SHA-256 `d2ddfeda78f9c3eaf6054a1c38ff2e50220bf5669f18928535bb4fbf6e6f29cf`；core hash `745cf6a87a94ba82a658d1252ecdf2f69f6f007de5740803afd9719c5779bb90`。`sources.f` 是實際完整 compile closure，`source_sha256.txt` 記錄每個檔案。包內 closure manifest 僅列 live top/core；其他共用模組採 final GROUP archive。

原 demo DUT 為 `dss_final/G2X2_N2_RC_GROUP_reg/src/recam_dss_hyp02_static_global_top.sv`，hash `9ea139f981255f82eec18d78d591cfe9658b1a284cf351636e6d2296bc2ffbf2`。此 static top 接受 `start_i`，沒有 state-update / test-done 四個 ports；新 CA-LIVE top 才有它們，也沒有 `start_i`。原版與新版本不能稱作相同 DUT 或相同介面。

同名 static top 的 `rtl/G2X2_N2_RC_GROUP_reg` 與該 final archive hash 相同；`rtl/dss_hyp02`、`rtl/G2X2_RC_GROUP_V1`、`dss_final/recam_dss_grid2x2_directional_rs2_cs2_m1_normalized_group_global_noscratch/src` 的同名 top hash 為 `c78d63e7d612b56d78d00e2fcf4d03b463813d3cb81b549f550f29795ae2578c`。`rtl/G2X2_N2_RC_GROUP_CONTINUOUS_ANALYSIS_LIVE_STATE_reg` 的同名 CA-LIVE top/core hash 與上述封存相同。不要在同一次 compile 混入同名版本。

共用 pivot-address-register 使用本 demo 的 VCS 相容副本（hash `16b0e388b59df1eb82fd20e9a9aa7d9771de782ec5d57cb759b304b095873736`）。原本 ff 和 comb 程序共用 loop 索引造成 VCS ICPD，副本將 comb 索引分離，見 `pivot_copy.diff`。前一 static demo 的同一 stimulus、原版與副本 24 個上升緣輸出 Verilator 比較一致；這不是對本 CA-LIVE 新案例或所有輸入的形式等價證明。

## 原 static demo：完整 input 審核

原 DUT declarations 為 `dss_final/G2X2_N2_RC_GROUP_reg/src/recam_dss_hyp02_static_global_top.sv:12-28`。原 TB 的 `tb_group_demo.sv:3-11,22-34` 定義同名訊號並以 `dut (.*)` 逐名接線；預設參數 ROW=9、PHYS_COL=13、HYBRID_LINE=13、ENTRIES=7。下表 static TB 訊號與 port 同名；值是 reset 後、此測試中的來源／變化，並非宣稱所有可能情況。全部方向均為 input。

| Port | module / 位寬 | TB 驅動、reset 後值與變化 | 未連接／X／Z |
|---|---|---|---|
| clk_i | static / 1 | always #10 週期 clock | 無 |
| rst_ni | static / 1 | 初始 0，40 ns 後 1 | 無 |
| start_i | static / 1 | 初始 0，脈衝一次；使用者清單未列 | 無 |
| pivot_valid_i | static / 5 | 初始化 1，保持 | 無 |
| pivot_rows_flat_i | static / 45 | TB slots 10,11,12,13,14，保持 | 無 |
| pivot_cols_flat_i | static / 65 | TB slots 100,101,102,103,104，保持 | 無 |
| row_gt1_i | static / 5 | 初始化 0，保持 | 無 |
| row_gt2_i | static / 5 | 初始化 0，保持 | 無 |
| row_gt3_i | static / 5 | 初始化 0，保持 | 無 |
| col_gt1_i | static / 5 | 初始化 0，保持 | 無 |
| col_gt2_i | static / 5 | 初始化 0，保持 | 無 |
| col_gt3_i | static / 5 | 初始化 0，保持 | 無 |
| hybrid_valid_i | static / 7 | 初始化 0，保持 | 無 |
| hybrid_pointer_flat_i | static / 21 | 初始化 0，保持 | 無 |
| hybrid_descriptor_i | static / 7 | 初始化 0，保持 | 無 |
| hybrid_differing_flat_i | static / 91 | 初始化 0，保持 | 無 |
| conventional_overflow_i | static / 1 | 初始化 0，保持 | 無 |
| state_update_i | **CA-LIVE** / 1 | 原 static DUT 無此 port；新 TB 明確 pulse | 不適用 |
| state_sa_i | **CA-LIVE** / 2 | 原 static DUT 無此 port；新 TB 指派 active SA | 不適用 |
| test_done_valid_i | **CA-LIVE** / 1 | 原 static DUT 無此 port；新 TB 明確 pulse | 不適用 |
| test_done_sa_i | **CA-LIVE** / 2 | 原 static DUT 無此 port；新 TB 指派 SA | 不適用 |

靜態 port/初始化檢查未發現 input 未接。另檢查原 demo FSDB 轉出的 VCD，17 個 DUT inputs 均出現，40 ns reset release 之後的記錄轉換沒有 X/Z（`original_input_vcd_audit.txt`）；原 testbench 並未內建 X/Z assertion，此結論僅限該次波形。

新 testbench 的 CA-LIVE DUT 同樣以同名 `.*` 接線；所有 inputs 在 `tb_cam_update_demo.sv:3-21` 初始化，控制與 pivot 的後續賦值見第 37–62 行，其他 flags 保持零。輸出在 reset 邊緣前可能為 X，這是一般未初始化狀態，勿解讀為未連接 input。

## 資料流及時序

`docs/date2026/latency/N2_COLLECTOR_TO_CA_LIVE_STATE_CONTRACT.md:79-105,122-150,195-220` 指出軟體 collector 的 11-Hybrid state 沒有已實作的完整 7-Hybrid Final-272 位元投影，也未定義 fault 到 policy update 的 cycle；不能直接串接宣稱 end-to-end。這裡兩個 display 事件被人手選定為獨立 row/column 的 synthetic pivot case，不是一般 fault-to-CAM 演算法。沒有展示 hybrid 更新，避免杜撰 encoding。

CA-LIVE core 在 `state_update_i && state_sa_i==active_sa_o` 的上升緣接受事件，update 優先、取消舊 scan 寫入，slot 從 0 重掃；外部的 post-update projection 在下一個 scan edge 提供給 analyzer，並需穩定到四個 slots 掃完（top 在 slot 3 擷取 pivot 地址）。來源：`recam_dss_hyp02_static_global_live_state_core.sv:69-78,122-170`，top 第 55、75–104 行。沒有 ready/backpressure port；只對 active SA 送事件，本例保持 state 至 freeze。非 active SA event 會被比較遮罩，ST_READY 不再處理 update；不要假設它是佇列。`test_done_valid_i/test_done_sa_i` 是 active SA 的完成事件，可與 update 或 scan 同時；最新 scan 完成加上 test-done 才 freeze，四 SA 完成後決策並使 `solution_ready_o` 有效。CA-LIVE 沒有 static top 的 `busy_o`/`done_o`；使用 `scan_active_o`、`active_sa_o`、`sa_result_frozen_o`、`solution_ready_o`。

5 個 pivot row 各 9 bits、physical column 各 13 bits，input slot j 為 `[9*j +:9]`／`[13*j +:13]`；valid 為 compact prefix。每 pivot 的 `row_gt1/2/3`、`col_gt1/2/3` 是各自超過 1/2/3 的 nested threshold flags。Hybrid entry j 的 pointer `[3*j+:3]` 指有效 pivot；descriptor 0 表示同 pivot row、differing column；descriptor 1 表示同 pivot column、differing row；differing field 為 `[13*j+:13]`，row 僅低 9 bits。見 analyzer `recam_shared_config_analyzer.sv:142-157,183-193` 及 `tb/n2_policy_decision_latency/tb_n2_policy_decision_latency.cpp:106-134`。

## 波形與結果

20 ns clock，所有事件在 negedge 設置、下一個 posedge 被 DUT 接收：

| 展示訊號開始時間 | testbench 動作 |
|---|---|
| 60 ns | SA0 demo fault valid，(row 10,col 100) |
| 80 ns | demo valid 降；人工 snapshot `pivot_valid=00001`，SA0 update 上升，90 ns 接收 |
| 120 ns | SA0 demo fault valid，(row 20,col 200) |
| 140 ns | 人工 snapshot `pivot_valid=00011`，SA0 update，150 ns 接收，重啟 scan |
| 180 ns | SA0 test-done pulse，190 ns 接收；230 ns freeze |
| 240、340、440 ns | SA1、2、3 各送空 snapshot update 與 test-done，下一個 posedge 接收 |
| 550 ns | `solution_ready_o=1`，輸出可觀察 |

此處 fault 到 snapshot 的間隔是**demo 人為安排**，非 collector 硬體 latency。`event_timeline.txt` 自 FSDB 轉出的 VCD 擷取。testbench 針對 timeout、active-SA 次序、每 SA freeze、group repairable、atomic commit 及 SA0 有效 line 作基本檢查。觀察：`repairable=1`，commit `f`，config `000`，pattern `1111`，line valid `7bdef`，row type `6318c`；SA0 slot0 column 100、slot1 column 200、slot2/3 row 0。Config0/Pattern1 對四個 slots 的型態與輸入地址之重建可由 `dss_group_pivot_address_regs.sv:32-47,79-87,120-140` 推導；選取結果和完整輸出是 DUT observed，並非獨立 golden。valid slots 不等於每一項都是故障：該 block 依配置輸出固定數量 slots，包含 inactive pivot 地址（本例為 0）。

展示建議：A `clk_i,rst_ni`；B `demo_address_valid,demo_fault_sa,demo_fault_row,demo_fault_col`（僅 TB）；C `pivot_valid_i,pivot_rows_flat_i,pivot_cols_flat_i,hybrid_valid_i`（TB 手工 snapshot，實際 DUT input）；D `state_update_i,state_sa_i,test_done_valid_i,test_done_sa_i`；E `scan_active_o,active_sa_o,scan_slot_o,scan_config_o,sa_result_frozen_o,solution_ready_o,group_repairable_o,selected_config_flat_o,selected_pattern_flat_o`；F `sa_commit_valid_o,final_repair_line_valid_flat_o,final_repair_is_row_flat_o,final_repair_address_flat_o`。對 SA s slot j：valid/type bit `s*5+j`，address `[13*(s*5+j)+:13]`；type 1 row（9 bits zero-extended），0 physical column；config `[3*s+:3]`，pattern `[4*s+:4]`。只在 valid 和有效決策時解讀。

## 重跑與 Verdi

原始 successful run 在 `/tmp/date2026_cam_demo_run_20261129` 執行，命令 `tcsh -f -c 'source ./run.csh'`，VCS / FSDB dumper V-2023.12；log、FSDB 和源檔已複製到此目錄。為保護已保存波形，先把 `run.csh`、`sources.f`、`tb_cam_update_demo.sv` 複製到新空的 run directory，再執行該命令；`sources.f` 指向此 repository 的絕對路徑，搬移後需更新。`fsdb2vcd` 讀回成功。

```sh
cd /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_CAM_UPDATE_DEMO
tcsh -f -c 'source /cad/synopsys/CIC/verdi.cshrc; verdi -ssf /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_CAM_UPDATE_DEMO/cam_update_demo.fsdb'
```

此 session `DISPLAY` 空，GUI 實際啟動返回 1：`Can't open display`（`verdi_open.log`）；未確認 GUI license 或載入，沒有儲存 signal configuration。請在有 display 的使用者 session 執行；已設定 X11 forwarding 的遠端 session 亦可嘗試，但未在此實測。

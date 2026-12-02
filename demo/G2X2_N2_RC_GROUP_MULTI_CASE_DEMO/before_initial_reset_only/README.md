# CA-LIVE GROUP：五組、多 SA 波形展示

本 testbench 連續完成五組 GROUP，每組均涵蓋四個 SA，每個 SA 都有非零且不同長度的 state-update 過程。原 static demo、原 CA-LIVE demo、production RTL 與原 FSDB 保留不變。

## 來源與 model 邊界

採方法 C：限制在**每筆 fault 的 row 與 column 均和先前不同**的 testbench state model。`src/SharedCollectorRecam.cpp:46-90` 的收集規則會在找不到 row/column relation 且有空間時加入新 pivot；`tb/recam/recam_shared_config_analyzer_test.cpp:331-339` 提供 `pivots(count)` 的 compact prefix snapshot，directed cases 見第 427–434 行。model 對這個受限情況將新地址放到下一個 pivot slot，置 valid bit，先前地址保持。每 row/column 僅一筆 fault，因此六組 >1/>2/>3 threshold masks 均為 0；無 hybrid relation，因此 hybrid valid/pointer/descriptor/differing 均為 0；無容量 overflow。本 model 在產生事件前檢查沒有共享 row/column，遇到這種不支援的輸入就失敗，沒有把所有 fault 普遍等同於新 pivot。

這個受限 model 不是通用 CAM／collector implementation。實際 raw-fault collector 到 Final CA-LIVE image 的完整轉換仍未確認，見 `docs/date2026/latency/N2_COLLECTOR_TO_CA_LIVE_STATE_CONTRACT.md:122-150,195-220`。沒有展示同 line 的 faults、hybrid 更新、collector counters 消除或 overflow 生成；沒有編造其 encoding。

**實際使用 1–4 筆/SA，不是約 12 筆。** 十二筆需要可追溯的相關 fault、hybrid／threshold／overflow 處理與完整投影。另有五筆獨立 pivot 的探索 run 未通過 coverage，不能用它擴充正式展示，詳見下文。

## 版本與 compile closure

HEAD `45a140f18326583a14673dada55d752a2d22bc98`，branch `integration/date2026-directional-canonical-v1`。

DUT：`dss_final/continuous_analysis_live/G2X2_N2_RC_GROUP_CA_LIVE/src/recam_dss_hyp02_static_global_live_state_top.sv`，SHA-256 `d2ddfeda78f9c3eaf6054a1c38ff2e50220bf5669f18928535bb4fbf6e6f29cf`；core hash `745cf6a87a94ba82a658d1252ecdf2f69f6f007de5740803afd9719c5779bb90`。

`sources.f` 是完整且實際使用的 closure；`source_sha256.txt` 保存全部 RTL 和 TB hash。使用 shared analyzer、selector、candidate store 和 package 的 final GROUP archive 版本。`archived_live_manifest.txt` 是封存 live package 的 top/core manifest。

VCS 使用本目錄 `dss_group_pivot_address_regs_vcs_copy.sv`，只將 comb 迴圈索引與 ff 索引分開，見 `pivot_copy.diff`。原因是原版共用 `sa`/`slot` 被 VCS 視為 ICPD 多程序驅動。`prior_copy_comparison/` 保留先前 static 單案例 Verilator 24 個上升緣一致的證據；這不是本次五組或所有輸入的形式等價證明。原始 RTL 未修改。

## 五組案例、數量與事件對應

| Case | SA0 faults | SA1 faults | SA2 faults | SA3 faults | 目的 |
|---|---:|---:|---:|---:|---|
| 1 | 1 | 2 | 3 | 4 | 逐 SA 增加 pivot 數 |
| 2 | 4 | 3 | 2 | 1 | 反向分配並檢查 reset 後不同地址 |
| 3 | 2 | 4 | 1 | 3 | 讓 SA1 承受較長更新序列 |
| 4 | 3 | 1 | 4 | 2 | 讓 SA2 承受較長更新序列 |
| 5 | 4 | 2 | 1 | 3 | 另一種分配與地址，確認第五組可完成 |

總計 50 筆展示 fault events、50 個 state updates、20 個 test-done events。每個 case 的四個 SA 都有不同數量、不同地址。

對 case c=1..5、SA s=0..3、fault index k=0..n-1，row=`40*c+6*s+k`，physical column=`1000*c+100*s+3*k+1`，均在 9-bit/13-bit 範圍內，且同 SA 內互異。`case_data.csv` 列出每筆 fault 地址及每一步 snapshot 的 packed hex；`events.csv` 記錄事件與 drive 時間。所有其餘欄位均為零。這是可重現的受限 model，不是硬體 collector timing。

每筆：negedge 拉高 `demo_address_valid` 並顯示地址；下一個 negedge 拉低，更新 pivot snapshot 並拉高 `state_update_i`；下一個 posedge 由 DUT 接受；下一個 negedge 降 update。兩筆之間保留展示用停頓。最後一筆後保持 projection，等待五個 negedge，再送 active SA 的 test-done pulse，直到 freeze 才切換下一 SA。`demo_*` 是 TB marker，不是 DUT raw-fault input；pivot/threshold/hybrid signals 才是實際 analyzer input。

CA-LIVE core 第 69–78、138–170 行規定 active-SA update 重啟 slot0 並壓制同一 edge 的舊 scan 寫入。沒有 backpressure port，也不會排隊保存 inactive-SA update。所有 input 保持至下一次 update，最後 snapshot 保持至 freeze。test-done 必須與 active SA 配對；freeze 需要完成最新 scan 和 test-done，四 SA freeze 後才 GROUP decision。本 TB 不在 freeze 以前切換 projection 到其他 SA。

## 各組 reset、波形定位與結果

core 第 138 行使 ST_READY 完成後忽略 updates；沒有 clear/restart/group-start port，因此**每組之前同步低有效 reset 三個 cycles**。TB reset 後檢查 active SA=0、candidate map、ready、repairability、commit、config、pattern、repair-valid/address 全為 0，避免前組污染。

在波形以 `demo_case_id` 辨識 1–5；`demo_case_running` 上升標示開始，`demo_case_done` 上升標示本組結果已擷取，之後保留四個 negedge 再進入下一次 reset。`demo_sa_id` 與 `demo_fault_index` 標示當前 SA 與筆次。

| Case | 開始 ns | 結果擷取 ns | observed repairable | commit | Config(flat hex) | Pattern(flat hex) |
|---|---:|---:|---:|---|---|---|
| 1 | 80 | 1380 | 1 | f | 000 | 1111 |
| 2 | 1540 | 2840 | 1 | f | 000 | 1111 |
| 3 | 3000 | 4300 | 1 | f | 000 | 1111 |
| 4 | 4460 | 5760 | 1 | f | 000 | 1111 |
| 5 | 5920 | 7220 | 1 | f | 000 | 1111 |

CSV/log 的 `%t` 時間單位是 ps（`time_ps` 欄），表中換成 ns。`results.csv` 保存全部 packed outputs；`simulation.log` 的 LINE 記錄列出每組所有有效 repair lines。

五組 selector 選取與精確完整地址為 **observed**。獨立檢查的 expected properties 是：每組完成、每 SA update/test-done 指向 active SA、freeze 達成、reset 清除、ready 前沒有 commit、repairable 時 commit=f／失敗時 commit=0、失敗時無有效 repair lines、reset 後所檢查的 inputs/outputs 沒有 X/Z。另對宣稱可修復的每個 SA，從 valid/type/address 逐一確認每筆受限 fault 有對應的 row 或 column repair line；這是此受限清單的 coverage property，不是 exact selector golden 或全硬體驗證。終端輸出的配置0有四個 line slots；inactive input 地址為0，因此一些有效 slots 仍顯示0，不能把每個 valid line 稱為存在故障。

## 五筆 pivot 的探索限制

`exploratory_five_pivot_failure/` 保存第一個探索 run（CASE5 的 counts 原為 5,4,3,2），包括 TB、FSDB、compile/simulation log、results/events。前四組完成，第五組 SA0 第五筆未被 repair outputs 覆蓋，coverage assertion 正確停止，不能稱為成功。

相關 RTL 中 analyzer 第 147 行只在 `pivot < matrix_size` 時加入 pivot dictionary；Config0 的 matrix_size=4，原版還是被 selector 選為可修復，輸出四個 slots 未涵蓋第五筆獨立地址。這是本 run 可重現的限制／待查問題，並未在本 demo 任務中修改 solver 或 production RTL，也沒有宣稱已找出所有上游 contract 的根因。正式五組已限制為1–4筆，且 coverage 全部通過。

## 執行證據、重跑與檔案

`run.csh` 使用 site VCS/Verdi setup，VCS 與 FSDB dumper 皆 V-2023.12。完整成功命令在 `run_directory.txt` 所示的獨立 run 目錄中執行：`timeout 90s tcsh -f -c 'source ./run.csh' > runner.log 2>&1`。實際 compilation/runtime license 成功；runner/log、FSDB、case data 已保存在本目錄。`fsdb_readback.log` 和 `multi_case_demo_check.vcd` 證明 FSDB 可讀回。`log_summary.txt` 是記錄筆數核對。

重跑請建立新空的 run 目錄，從此目錄複製 `run.csh`、`sources.f`、`tb_multi_case_demo.sv` 進去，從該新目錄執行上述命令。`sources.f` 含 repository 絕對路徑，搬移 repository 後需更新。不要在本成果目錄直接重跑覆寫 FSDB/log。build 可從 sources 重建，暫存 build 位置保留在 `run_directory.txt`。

## Verdi

FSDB：`/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/multi_case_demo.fsdb`。

```sh
cd /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO
tcsh -f -c 'source /cad/synopsys/CIC/verdi.cshrc; verdi -ssf /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/multi_case_demo.fsdb'
```

本 session DISPLAY/Wayland display 空，實際 GUI attempt 回傳1、`Can't open display`（`verdi_open.log`、`verdi_status.txt`）。GUI/GUI license/FSDB載入未確認，沒有已儲存的 signal configuration。請由有圖形環境或已設定 X11 forwarding 的使用者 session 執行此命令；此 forwarding 路徑未實測。`SIGNALS.md` 為實際訊號的建議分組，非 GUI 驗證的配置。

輸入 slot j：row `[9*j+:9]`，physical column `[13*j+:13]`，pivot-valid bit j。輸出 SA s、slot j：valid/type bit `s*5+j`，address `[13*(s*5+j)+:13]`；type=1 為9-bit row零延伸、0為physical column。ConfigID `[3*s+:3]`，PatternID `[4*s+:4]`。僅在有效決策及 valid bit=1 時解讀。dump 已更新為完整階層，包含深層 analyzer matrix、dictionary 與 pivot address arrays。

交付 runner 額外要求 terminal PASS marker，因這個 VCS 的某些 `$fatal` 結束可能仍返回0；此純 log gate 已對成功與失敗 log 分別核對（`runner_marker_check.txt`），沒有以 process exit0取代模擬通過判定。最終 source hashes 亦包含 runner。


完整階層波形更新：TB 使用 `$fsdbDumpvars(0, tb_multi_case_demo, "+all")` 與 `$fsdbDumpMDA(0, tb_multi_case_demo)`；VCS 使用 `-debug_access+all +memcbk`。已重跑且通過原有檢查，並經 fsdb2vcd 核對 analyzer matrix/dictionaries、candidate store、selector 和 pivot arrays（full_hierarchy_check.txt）。原先的淺層 FSDB、TB、runner 和 logs 備份在 before_full_hierarchy/。新執行目錄見 full_hierarchy_run_directory.txt。請在 Verdi 重新開啟目前同名 FSDB，再展開 tb_multi_case_demo.dut.analyzer 等 scope；不需要使用備份波形。

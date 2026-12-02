# G2X2 N2 RC GROUP：教授波形展示

此 demo 接收 synthetic analyzer state，展示 GROUP 決策及 repair-line 輸出；它不是 BIST 或 raw-fault collector。原始 FSDB 保留在本目錄 `group_demo.fsdb`。

## 目錄與版本

- `tb_group_demo.sv`、`run.csh`、`sources.f`：展示 stimulus、VCS runner、實際使用的 source closure。
- `dss_group_pivot_address_regs_vcs_copy.sv`、`pivot_copy.diff`、`copy_sha256.txt`：VCS 相容子模組副本、差異、hash。
- `original_source_manifest.txt`、`source_sha256.txt`、`fsdb_copy_sha256.txt`：原 functional manifest、封存 sources hash、搬遷前後 FSDB hash。
- `group_demo.fsdb`：原始波形；`group_demo_check.vcd` 為 FSDB 讀回檢查。
- `compile.log`、`simulation.log`、`run_2023.log`、`fsdb_readback.log`、`verdi_open.log`、`verdi_finalize_attempt.log`：各階段紀錄；失敗嘗試與 2024 版紀錄亦保留。
- `comparison/`：Verilator 逐上升緣比較、source hashes、輸出 CSV 與 build log。
- `rerun_check/`：搬遷後另開目錄的重跑紀錄；`csrc/`、`simv*` 和舊工具 log 目錄均保留，雖 build 產物可重建，但並未丟棄。
- `README_original_tmp_run.md`：搬遷前說明，保留作歷史紀錄，其中舊 `/tmp` 路徑不再是現在的重跑位置。

HEAD `45a140f18326583a14673dada55d752a2d22bc98`，branch `integration/date2026-directional-canonical-v1`。目標 top SHA-256 `9ea139f981255f82eec18d78d591cfe9658b1a284cf351636e6d2296bc2ffbf2`。實際來源均為封存目錄版本，只有 pivot-address-register 使用副本。原 VCS 對同時被 always_ff 與 always_comb 修改的共用 `sa`、`slot` 迴圈變數報 ICPD；副本只把 combinational 的兩個迴圈索引改名分離，見 `pivot_copy.diff` 和 `vcs_original_compile.log`。Verilator 4.028 對相同 stimulus 比較原版與副本 24 個上升緣，done、repairable、commit、config、pattern、valid、type、全部 address bit 一致（`comparison/result.txt`）。這是單案例模擬一致，非形式等價。

## 展示案例

輸入採既有 `tb/recam/recam_shared_config_analyzer_test.cpp` 的 directed `pivots(1)`：`pivot_valid_i=00001`；slot 0 有效 row 10 / physical column 100；slots 1–4 無效但其 input 地址依序為 row 11–14、column 101–104。六個 threshold masks、hybrid valid／pointer／descriptor／地址及 overflow 均為 0。這符合 compact-prefix、unique-active-pivot 與 threshold 巢狀限制，但不是經 collector 證實的 raw fault set。相同 state 在四個 SA 排程期間保持不變；`start_i` 在 idle 時脈衝一次。

觀察結果：start 接受後 17 cycles `done=1`, `repairable=1`, `commit=f`, `selected_config=000`, `selected_pattern=1111`, `line_valid=7bdef`, `is_row=6318c`。四個 SA 各有 valid slots 0–3：column 100、column 101、row 12、row 13。slot 0 的 column 100 對應唯一有效 pivot；其餘是配置內可輸出的 line slots，不能直接稱為已證實的故障。

為什麼 inactive slots 仍影響輸出：`dss_group_pivot_address_regs.sv` 第 98–115 行儲存每個 SA 的全部五個輸入 slot 地址，並不以 `pivot_valid_i` 過濾；第 125–139 行依 commit、ConfigID 決定 active slot 數。Config 0 有四個 slots；Pattern 1 的 row mask 是 `01100`，故 slots 0、1 選 column，2、3 選 row。若 inactive input 地址改變，這些有效 slot 的輸出地址也會改變；不能據 valid 位元推論原始故障存在。這個解碼可由 RTL 直接核對；controller 選中 Config 0 / Pattern 1 是此 run 的 observed result，並非獨立 golden。

SA `s`、slot `j` 的 output valid/type bit 是 `s*5+j`，13-bit 地址是 `[13*(s*5+j) +: 13]`；type 1 為 9-bit row 零延伸，type 0 為 13-bit physical column。每 SA ConfigID 為 `[3*s +: 3]`、PatternID 為 `[4*s +: 4]`。輸入 rows `[9*j +: 9]`、columns `[13*j +: 13]`。只在該 line-valid bit 為 1 時解讀地址，並於 done/commit 事件擷取。

## 模擬與重新開啟

成功紀錄使用 tcsh、VCS V-2023.12 和 Verdi FSDB dumper V-2023.12，且實際 VCS 編譯／模擬成功。重跑會覆寫當前工作目錄下同名 build、log 與 FSDB；先建立新目錄，只複製 `run.csh`、`sources.f`、`tb_group_demo.sv`，再在該目錄呼叫：

```sh
tcsh -f -c 'source ./run.csh' > runner.log 2>&1
```

`sources.f` 的副本路徑指向本 repository 的 demo 目錄；搬移 repository 後須調整。runner 對應 `std` 選單實際 source 的 site scripts，VCS 明確選 2023.12。選單的 `q` 會結束 tcsh，因此不能先 `std`、`q` 再在同一 shell 繼續執行命令。

圖形 session 中：

```sh
cd /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_FSDB
tcsh -f -c 'source /cad/synopsys/CIC/verdi.cshrc; verdi -ssf /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_FSDB/group_demo.fsdb'
```

若使用已設定 X11 forwarding 的遠端連線，請先由使用者連入已啟用 forwarding 的 session（例如站點允許時使用 `ssh -X`），確認該 session 的 display 可用後再執行上述命令；此步驟未實測。本 session `DISPLAY` 與 `WAYLAND_DISPLAY` 均空，Verdi 實際嘗試退出 1，錯誤 `Can't open display`，見 `verdi_finalize_attempt.log`。GUI 載入、GUI license 與 signal configuration 均未確認。FSDB 曾以 `fsdb2vcd` 成功讀回。

建議在 `tb_group_demo` scope 中分組：A 控制 `clk_i rst_ni start_i busy_o done_o`；B 輸入 `pivot_valid_i pivot_rows_flat_i pivot_cols_flat_i`、threshold masks、`hybrid_valid_i conventional_overflow_i`；C `group_repairable_o sa_commit_valid_o selected_config_flat_o selected_pattern_flat_o`，可選 `dut.current_sa current_slot current_config`；D `final_repair_line_valid_flat_o final_repair_is_row_flat_o final_repair_address_flat_o`。先講 SA0 的切片。無已儲存的 GUI 配置。

搬遷後的 `rerun_check/` 實測：VCS 編譯完成，但模擬開始建立 FSDB 後程序進入系統 I/O 等待，未在合理時間內完成；已停止該次程序，保留其 log 和不完整輸出。故原有成功 run 與 Verilator 比較有效，搬遷後的完整 VCS 重跑仍待在正常 I/O 環境確認。

# 單一 CA-LIVE GROUP DUT、五組連續案例、雙 reset 訊號

同一次模擬、不中斷時間、單一 `tb_multi_case_demo.dut` 依序執行五組，所有案例錄於 `multi_case_demo.fsdb`。Production RTL未修改；不再使用五個DUT instance。

## 兩個 reset：皆為低有效

| TB 訊號 | 連接 | 波形行為 |
|---|---|---|
| `rst_` | 明確接至 `dut.rst_ni` | 模擬開始與每組之前觸發；五組共五次assertion |
| `rst` | 不接DUT，只作TB顯示標記 | 僅開始時為0，在60ns拉高，此後保持1 |

**實際電路有組間reset。** `rst`僅是顯示標記，不能用它宣稱硬體只經過一次reset。真正控制電路的訊號是`rst_`，完整保留於FSDB，請在說明電路運作時一併展示。所有protocol/XZ檢查也依真正的`rst_`啟用。

`dual_reset_check.json`由FSDB讀回的VCD核對：`rst`只有0→1一次；`rst_`與`dut.rst_ni`逐次轉換完全一致；只有一個analyzer scope。每次組間reset保持三個cycles，檢查candidate map、ready、commit、選擇結果、repair-valid/address皆清除，active SA回到0。

## 案例及時間

| Case | SA0 | SA1 | SA2 | SA3 | 合計fault | 開始ns | 結果擷取ns |
|---|---:|---:|---:|---:|---:|---:|---:|
| 1 | 12 | 13 | 14 | 12 | 51 | 80 | 4660 |
| 2 | 14 | 12 | 13 | 14 | 53 | 4820 | 9560 |
| 3 | 13 | 14 | 12 | 13 | 52 | 9720 | 14380 |
| 4 | 12 | 14 | 13 | 12 | 51 | 14540 | 19120 |
| 5 | 14 | 13 | 14 | 13 | 54 | 19280 | 24100 |

共261個不同fault cells、261個state updates、20個SA test-done events。以demo_case_id、demo_case_running、demo_case_done辨識case；demo_sa_id和demo_fault_index辨識SA/筆次。CSV的time_ps欄為ps，上表換算ns。

## state來源與既有失敗

`generate_snapshots.cpp`直接重用repository `src/SharedCollectorRecam.cpp`的原始`collect(prefix,0,3,3)`，`make snapshots`可重新產生資料。每SA有兩個row，交錯送入12–14筆fault、column均互異。projection取實際pivot地址、row/column計數及hybrid record；每個prefix檢查沒有buffer/overflow且hybrid<=7，本資料peak=4，沒有截斷。可觀察hybrid加入、threshold上升與Must-row清除hybrid。這仍是軟體collector→受限demo投影→RTL replay，非完整硬體CAM整合或通用Final-image轉換證明。`case_data.csv`、`snapshots.mem`保留逐筆資料；fault→state及update間隔是TB設定。

五組input、scan/freeze和GROUP決策均完成，並通過每組reset清除、active-SA次序、數量及reset後XZ等檢查。但原有repair coverage問題仍存在：DUT回報repairable=1、commit=f、config=000、pattern=1111，卻沒有覆蓋全部輸入fault。五組各有43、45、44、43、46筆未被輸出的有效repair lines覆蓋，共221筆；終端明確報FAIL，runner返回3。不能把五組輸入完成稱為修復驗證通過。新結果的實際repair輸出與修改前五instance版本一致，這是比較紀錄，並非獨立golden。

## 編譯、重跑與來源

實際run路徑見 `dual_reset_run_directory.txt`；VCS及FSDB dumper為V-2023.12。執行 `timeout 90s tcsh -f -c 'source ./run.csh' > runner.log 2>&1`，不加CASE_ID即可同一次模擬跑五組。重跑請建立新空run目錄，複製run.csh、sources.f、tb_multi_case_demo.sv、snapshots.mem後執行；避免覆寫此處保存波形。`+CASE_ID=n`仍可只跑一組。`run_cases.csh`是舊的獨立模擬helper，最新展示不使用它。

HEAD 45a140f18326583a14673dada55d752a2d22bc98，branch integration/date2026-directional-canonical-v1。DUT為封存CA-LIVE top，hash d2ddfeda78f9c3eaf6054a1c38ff2e50220bf5669f18928535bb4fbf6e6f29cf。sources.f及source_sha256.txt記錄實際source closure與hash。沿用先前VCS相容pivot-register副本，diff與先前比較證據保留；未全面形式等價。沒有加入GROUP restart或修改任何production RTL。

修改前的五instance TB、FSDB與logs存於 `before_dual_reset/`；其他歷史備份和per_sa_cases保留，但不能混稱為最新單一DUT波形。

## Verdi

完整FSDB：`/home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/multi_case_demo.fsdb`。

```sh
cd /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO
tcsh -f -c 'source /cad/synopsys/CIC/verdi.cshrc; verdi -ssf /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/multi_case_demo.fsdb'
```

先放clk_i、rst、rst_、demo_case_id，再依序看fault markers、state inputs、scan/freeze及決策/repair outputs。內部階層回到 `dut.analyzer`、`dut.core`、`dut.core.candidate_store`、`dut.core.static_selector`、`dut.pivot_address_regs`。維持完整階層與MDA dump，FSDB已成功讀回；本次未重新測GUI。

SA s slot j：valid/type bit為s*5+j，13-bit address為[13*(s*5+j)+:13]；type=1表示9-bit row零延伸，0表示physical column。ConfigID [3*s+:3]、PatternID [4*s+:4]。僅在有效決策與line-valid為1時解讀地址。

## Display-only BIST start marker

`start_i` is a TB-only marker, not connected to DUT. Following startup `rst` deassertion at 60 ns, it is high from 80 to 100 ns (one 20 ns clock period), once only. It does not pulse on subsequent `rst_` resets. The input sequence and DUT wiring remain unchanged.

Updated full-hierarchy waveform and execution evidence are in `start_marker_run/`; earlier waveforms are retained. Readback verified the pulse (`start_marker_check.json`). VCS compiled and all five cases completed; the existing 221 repair coverage mismatches remain, so this is not a repair-correctness PASS.

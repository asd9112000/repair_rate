# CA-LIVE GROUP：單次模擬、五組案例、單一 FSDB

目前 TB 已改成同一次simulator process依序執行五組，單一multi_case_demo.fsdb保存全部案例。每個 SA 各12–14筆，一組四個SA共48–56筆。實際五組分別為51、53、52、51、54筆，合計261筆。所有fault都是不同physical cell，不是重複同一個地址湊數。

**最新結果：五組都完成fault輸入、scan/freeze與GROUP決策，但repair coverage檢查全部失敗。** DUT回報repairable=1不代表它已正確修復這些fault；本成果保留完整失敗波形，不宣稱通過修復驗證。細節見per_sa_summary.csv。

## 案例與reset

| Case | SA0 | SA1 | SA2 | SA3 | GROUP總數 | 未被輸出repair lines覆蓋的fault |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 12 | 13 | 14 | 12 | 51 | 43 |
| 2 | 14 | 12 | 13 | 14 | 53 | 45 |
| 3 | 13 | 14 | 12 | 13 | 52 | 44 |
| 4 | 12 | 14 | 13 | 12 | 51 | 43 |
| 5 | 14 | 13 | 14 | 13 | 54 | 46 |

維持rst_ni僅在模擬開始時為0，三個cycles後拉高為1，此後沒有再降低。**這次使用五個獨立DUT instance，依序每個instance執行一組**，instance名稱為 `tb_multi_case_demo.case_duts[0..4].dut`。它們共用初始reset；更新與test-done僅送到當前case，且各自有獨立的replay projection暫存，已完成的projection不被下一組覆寫。這是testbench安排，不代表同一個硬體DUT已具備GROUP restart功能。production RTL仍未修改。

TB頂層的ready/repair/scan等訊號是當前instance輸出的選擇結果；`demo_case_id=1..5`、`demo_selected_dut=0..4`標示對應關係。可在各instance內看到各自保持的狀態。所有CASE的fault仍是原collector-prefix replay，無新增或編造state。

## fault與實際collector state的來源

`generate_snapshots.cpp` 在demo translation unit include原repository的 `src/SharedCollectorRecam.cpp`，直接呼叫其原始 `collect(prefix,0,3,3)`，沒有複製改寫collector邏輯。include僅供測試存取其內部state；linker section GC移除未使用的solver函式，沒有用此方法取代正式public API。用本demo的Makefile執行 `make snapshots` 已通過；snapshot_generator.log記錄261個prefix，peak_retained_hybrids=4、buffer=0、overflow=0。

collectorRows/Columns=3取自N2支援configuration的最大row/column envelope；`solveSharedCollectorConfigSet`也取request set中的最大值（src/SharedCollectorRecam.cpp:356-367）。每個SA使用兩個不同row，fault交錯送往這兩列，所有column互異：case c=1..5、SA s=0..3、fault k=0..n-1，row=`40*c+6*s+(k%2)`，physical column=`1000*c+100*s+3*k+1`。因此12筆為每row6筆、13筆為7+6、14筆為7+7。

每個prefix均由原collector重新計算：前兩筆為兩個pivot；後續同row fault成為hybrid；row計數超過3後，原collector的Must-row規則清除該pivot的same-row hybrid（第92–115行）。projection從實際pivot row/column、rowCounts/columnCounts產生>1/>2/>3 flags；hybrid pointer、rowIsDifferent和fault地址直接取自collector record。descriptor=0表示同pivot row、differing column，1表示同pivot column、differing row（analyzer第183–193行）。本組資料只有descriptor0，不自行發明其編碼。

本demo的state projection只接受pivots<=5、retained hybrids<=7、沒有buffer或overflow的狀態，否則生成器明確拒絕。本次每個prefix均在此範圍（hybrid最多4），無截斷、無11→7通用壓縮的宣稱。這仍是**軟體collector prefix → demo投影 → RTL replay**，不是已串接的硬體CAM；完整通用Final-image等價仍未證明。

`case_data.csv`列出全部261筆fault、pivot/hybrid數、threshold及packed snapshot；`snapshots.mem`為294-bit replay record：高22bits是9-bit fault row+13-bit column，低272bits依TB串接順序保存實際DUT inputs。TB以$readmemh載入，fault展示後一個cycle更新state，state_update脈衝在下一posedge被active SA接受。即使後期Must-row投影未改變，demo仍對每筆fault送update，這是測試安排，不是已驗證的collector update-event規則。故障到state的間隔亦非硬體latency。

每個SA最後一筆後保持state至scan/freeze完成再換SA；state_sa/test_done_sa均檢查等於active SA。snapshot壓成兩個pivot，所以fault數不再等於pivot數。TB另有每SA12–14與GROUP48–56計數assertion；fault coverage錯誤會累積至完整輸入及輸出記錄後才$ fatal停止，沒有移除或改成PASS。

## 實測輸出與限制

五組均觀察到repairable=1、commit=f、config=000、pattern=1111。這些是observed；獨立coverage check將每筆已送fault與有效repair row/column比對，五組皆有未覆蓋fault，因此整體結果為FAIL。每組events.csv含12–14筆/SA的實際輸入紀錄，results.csv包含coverage_errors；simulation.log列出每筆COVERAGE_MISMATCH與所有有效repair lines。

例如CASE1 SA0：兩個pivot row40/41，anchor column1001/1004，最後row_gt3=00011。DUT輸出選取column1001/1004及inactive row0/0，故第三筆(row40,column1007)沒有被覆蓋。需後續核對collector投影、analyzer candidate-mask語意與pivot-address reconstruction的整合；本次沒有修改production RTL或把輸出重新解釋為已修復。

VCS對某些fatal仍可能返回0，所以run.csh以終端PASS marker決定通過；本次失敗不能依simulator exit0稱為成功。五組fault資料送入及決策完成，並不表示repair驗證通過。

## 執行與波形

最新單次模擬run路徑見 `single_simulation_run_directory.txt`。實際命令為 `timeout 90s tcsh -f -c 'source ./run.csh' > runner.log 2>&1`，不加CASE_ID，五組依序送到五個instance。`ALL_CASE_INPUTS_COMPLETE cases=5 faults=261`證明五組輸入及決策均完成；之後因總計221個coverage mismatch返回FAIL（runner exit3）。不能把輸入完成稱為修復驗證通過。

| Case | 開始ns | 結果擷取ns | DUT instance |
|---|---:|---:|---|
| 1 | 80 | 4660 | case_duts[0].dut |
| 2 | 4760 | 9520 | case_duts[1].dut |
| 3 | 9620 | 14300 | case_duts[2].dut |
| 4 | 14400 | 19000 | case_duts[3].dut |
| 5 | 19100 | 23940 | case_duts[4].dut |

`multi_case_demo.fsdb`是完整五組同一次模擬的波形；`results.csv`包含五組實測輸出，`events.csv`記錄261筆fault events。`single_simulation_check.txt`記錄FSDB讀回核對：五組result records、五個analyzer scope、rst僅0→1一次。全階層與MDA持續錄製。

重跑：在新空run目錄複製 `tb_multi_case_demo.sv`、`sources.f`、`snapshots.mem`、`run.csh`，再用上述命令執行。每個instance只初始reset一次。`+CASE_ID=n`仍可選擇僅跑其中一組。舊`run_cases.csh`是五次獨立模擬的歷史helper，本次單一FSDB不需要使用它。`per_sa_cases/`仍保留先前五次獨立模擬的紀錄，不能與最新單次模擬混淆。

在有display的session開啟全部五組：

```sh
cd /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO
tcsh -f -c 'source /cad/synopsys/CIC/verdi.cshrc; verdi -ssf /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/multi_case_demo.fsdb'
```

先加入demo_case_id、demo_case_running、demo_case_done，依其切換看五組；頂層input/output是當前case的展示訊號。看內部analyzer時展開對應的 `case_duts[N].dut.analyzer`，N=case_id-1。`demo_sa_fault_count`每SA累計、`demo_group_fault_count`每組累計、`demo_total_fault_count`全模擬累計；`coverage_error_count`為當前組錯誤、`total_coverage_errors`為累積錯誤。

本次未重新啟動GUI；先前session無display的限制未改動。修改前的單instance TB、FSDB與logs保存在 `before_single_simulation/`。

## 版本與保留成果

HEAD 45a140f18326583a14673dada55d752a2d22bc98，branch integration/date2026-directional-canonical-v1。CA-LIVE top hash d2ddfeda78f9c3eaf6054a1c38ff2e50220bf5669f18928535bb4fbf6e6f29cf。sources.f/source_sha256.txt保存RTL、collector、TB、generator、mem與runner雜湊。沿用VCS相容pivot-register副本（pivot_copy.diff），未全面形式等價；production RTL未改動。

`before_per_sa_fault_12_14/`保留更改前的TB與成果；`per_sa_first_coverage_failure/`保存第一次新collector序列的fail-fast版本與波形。其他先前static/CA-LIVE demo均保留。使用者前一則訊息所指每GROUP合計12–14的中途修改在before_per_sa_fault_12_14內留存，但這份成果已按最新要求改成**每SA各12–14**。

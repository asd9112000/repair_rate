# CA-LIVE GROUP：每個 SA 12–14 筆 fault

目前 TB 已改為每個 SA 各12–14筆，一組四個SA共48–56筆。實際五組分別為51、53、52、51、54筆，合計261筆。所有fault都是不同physical cell，不是重複同一個地址湊數。

**最新結果：五組都完成fault輸入、scan/freeze與GROUP決策，但repair coverage檢查全部失敗。** DUT回報repairable=1不代表它已正確修復這些fault；本成果保留完整失敗波形，不宣稱通過修復驗證。細節見per_sa_summary.csv。

## 案例與reset

| Case | SA0 | SA1 | SA2 | SA3 | GROUP總數 | 未被輸出repair lines覆蓋的fault |
|---|---:|---:|---:|---:|---:|---:|
| 1 | 12 | 13 | 14 | 12 | 51 | 43 |
| 2 | 14 | 12 | 13 | 14 | 53 | 45 |
| 3 | 13 | 14 | 12 | 13 | 52 | 44 |
| 4 | 12 | 14 | 13 | 12 | 51 | 43 |
| 5 | 14 | 13 | 14 | 13 | 54 | 46 |

維持rst_ni僅在模擬開始時為0，三個cycles後拉高為1，此後沒有再降低。因目前CA-LIVE core完成後停在ST_READY且沒有group restart port，五組採**五次獨立模擬**；每次選一組，並非同一DUT instance在無reset下連續完成五組。FSDB讀回確認每次rst只有0→1。不加+CASE_ID時仍嘗試原本五組順序，既有restart限制仍存在；不要把維持高位的ready當成第二組新結果。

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

`per_sa_fault_12_14_run_directory.txt`列實際暫存build位置。實際先以 `tcsh -f -c 'set argv=(+CASE_ID=1); source ./run.csh'` 編譯並跑CASE1，再在各case子目錄以相同binary加 `+CASE_ID=2` 到5，所有run完整保存。每個run只初始reset一次，沒有任何inter-case強制clear/force。根目錄multi_case_demo.fsdb是CASE1；五份完整階層波形與log在：

- `per_sa_cases/case_1/multi_case_demo.fsdb`
- `per_sa_cases/case_2/multi_case_demo.fsdb`
- `per_sa_cases/case_3/multi_case_demo.fsdb`
- `per_sa_cases/case_4/multi_case_demo.fsdb`
- `per_sa_cases/case_5/multi_case_demo.fsdb`

五份FSDB皆成功fsdb2vcd讀回；每次確認hybrid peak=4、row_gt3曾為3，及rst僅初始0→1。dump維持全階層+MDA，可看dut.analyzer.matrix、dictionary、core、candidate_store、pivot_address_regs。`demo_fault_index`顯示每SA1..14筆、`demo_sa_fault_count`每SA累計、`demo_group_fault_count`每組累計；coverage_error_count顯示未覆蓋數。

重新產生資料，在本目錄 `make snapshots`。重跑先建空目錄，複製 `tb_multi_case_demo.sv`、`sources.f`、`snapshots.mem`、`run.csh`後執行以上+CASE_ID命令。`run_cases.csh`另提供一次compile、五個獨立sim process的重跑方式（複製該script至空run目錄後source），最後任何一組無PASS均返回3；不會將目前五個coverage失敗報成通過。實際驗證命令為前述原runner及逐CASE binary invocation；新helper僅作重現便利腳本。

有display的session開啟例如CASE1：

```sh
cd /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO
tcsh -f -c 'source /cad/synopsys/CIC/verdi.cshrc; verdi -ssf /home/asd9112000/repair_rate_date2026_canonical/demo/G2X2_N2_RC_GROUP_MULTI_CASE_DEMO/per_sa_cases/case_1/multi_case_demo.fsdb'
```

將case_1改為case_2至case_5可看其他組。本次沒有重新啟動GUI；先前session無display的限制仍未改動。

## 版本與保留成果

HEAD 45a140f18326583a14673dada55d752a2d22bc98，branch integration/date2026-directional-canonical-v1。CA-LIVE top hash d2ddfeda78f9c3eaf6054a1c38ff2e50220bf5669f18928535bb4fbf6e6f29cf。sources.f/source_sha256.txt保存RTL、collector、TB、generator、mem與runner雜湊。沿用VCS相容pivot-register副本（pivot_copy.diff），未全面形式等價；production RTL未改動。

`before_per_sa_fault_12_14/`保留更改前的TB與成果；`per_sa_first_coverage_failure/`保存第一次新collector序列的fail-fast版本與波形。其他先前static/CA-LIVE demo均保留。使用者前一則訊息所指每GROUP合計12–14的中途修改在before_per_sa_fault_12_14內留存，但這份成果已按最新要求改成**每SA各12–14**。

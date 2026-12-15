# LifeQuest 系統需求規格 v2.0
## 0 修訂與待決議
|版本|日期|說明|
|---|---|---|
|v0.1|2026-12-15|初始範圍與分層|
|v1.0|2026-12-15|本機版本、任務完成時間 migration、測試|
|v2.0|2026-12-15|FR-08～10 戰鬥、職業、鍛造|
以上為本次交付的規格版本，不代表曾有獨立 Git 提交。Q-01 多人同步：建議延至 v2，未決。Q-02 每週統計是否納入已刪除任務：目前完成率採現存任務，歷史另保留，待使用者確認。
## 1 目的與範圍
以現實待辦事項換取 RPG 經驗、金幣與裝備。單人本機、繁體中文。三個核心切片：任務、結算、角色；另有商店、背包、成就、統計視圖。不做登入帳密、線上交易、多人、雲端、生成式 AI API。AI 用於開發流程。
D-01 SQLite 本機持久化；D-02 每 100 EXP 升一級；D-03 任務完成不可編輯或重複領獎；D-04 刪除任務保留歷史與獎勵；D-05 每日以台灣日期重置，登入每日 +5 G；D-06 同類裝備只能穿一件；藥水購買即使用；D-07 初始 100 G；D-08 原生 Node HTTP、SQLite，零外部套件；D-09 近七日完成率分母為現存相關任務（七日建立、仍未完成或七日完成），每項計一次，歷史次數獨立統計。
## 2 功能需求
|編號|優先|需求與驗收|
|---|---|---|
|FR-01|P0|新增、編輯、刪除、篩選任務；名稱 1–80 字，分類 1–20 字，難度 0–4，daily 布林；完成後禁止編輯|
|FR-02|P0|完成任務原子更新任務、玩家與流水；重複完成回 409；難度獎勵依序 20/10、50/20、100/50、200/100、500/250 EXP/G|
|FR-03|P0|名稱 1–24 字；LV=1+floor(XP/100)，基礎三屬性 10+2×LV，加上裝備；顯示經驗進度|
|FR-04|P1|跨日重置每日任務與登入獎勵，連續登入計算|
|FR-05|P1|購買、背包、穿卸裝備、藥水；拒絕餘額不足與重複裝備購買|
|FR-06|P1|五種成就、等級稱號、近七日統計與歷史搜尋；刪除任務後歷史保留|
|FR-07|P0|migration 002 新增 completed_at，舊資料不丟失；完成時間顯示|
NFR-01 本機 127.0.0.1，無外部 CDN；NFR-02 SQL 參數化、文字轉義、16KB 請求上限；NFR-03 自動測試與 lint 可重跑；NFR-04 行動版響應式，錯誤有提示。
## 3 架構
瀏覽器 public/ → Controller (src/server.js) → Facade (src/facade.js) → Repository (src/repository.js) → SQLite。
Controller 只負責 HTTP、路由、JSON、錯誤；不可直接執行 SQL。Facade 決定業務規則及交易；不可依賴 HTTP。Repository 負責參數化存取、migration、交易；不可決定獎勵。UI 不直接操作 DB；UI 等級公式依 D-02 顯示，後端成就以相同公式判斷。
## 4 P0 流程與畫面
FR-01：開啟表單→填欄位→POST/PATCH→驗證→存入→更新清單；錯誤保留表單；刪除前確認。FR-02：點完成→刷新每日狀態→交易內檢查 done→依難度結算→寫入時間與流水→檢查成就→提交；錯誤 rollback；409 顯示已領取。FR-03：載入玩家→計算等級與裝備加成→顯示；更名 PATCH，非法名稱拒絕。FR-07：啟動時讀 migration 歷史→未套用 SQL 交易→記錄版本；失敗 rollback；UI 顯示 completed_at（舊值 null 不顯示）。
畫面四態：loading 初次載入文字；empty 無任務/背包/搜尋結果；success 顯示資料與 toast；error 載入失敗可重試、操作錯誤 toast。操作中前端 busy 防重入。
## 5 資料庫
player(id PK,name,xp,gold,last_login,streak)；tasks(id PK,title,category,difficulty,daily,done,created_at,completed_at nullable)；ledger(id PK,task_id FK nullable ON DELETE SET NULL,label,xp,gold,day)；inventory(item_id PK,equipped)；achievements(id PK,unlocked_at)；migrations(version PK)。001 建表；002 ALTER TABLE 新增完成時間，不改已套用檔。詳見 docs/ER.md。
## 6 API
詳見 docs/API.md；成功回最新 state，失敗回 {error}，400 驗證、404 不存在、409 重複、413 超量、500 非預期。
## 7 開發與驗收
Node 22.13+；npm run lint、npm test、npm start。先規格、分支、計畫、測試、實作、審查、手動操作，再由本人 commit。FR-01/02/03 優先展示。保留真實 CLI 與 Git 紀錄。

## 8 v2.0 增量（2026-12-15）
FR-08 P1：完成任務獲得 1 點冒險能量；初始 3 點。五張地圖依等級解鎖，開戰扣 1 點；戰鬥狀態持久化，不能重複開戰。FR-09 P1：戰士、法師、刺客、騎士職業；普通攻擊、職業技能（每場兩次）、防禦；力量/智慧影響傷害，體力影響生命，職業影響攻防。勝利取得 EXP、金幣及材料；失敗不退能量。FR-10 P1：材料及金幣強化已擁有裝備，最高 +5；每級增加 2 屬性；裝備品質由強化級別決定。非範圍：多人、即時戰鬥、隨機掉落、獨立製造配方。新 migration 003 保留舊存檔。戰鬥及鍛造規則由 Facade 呼叫 adventure 業務模組；HTTP 只路由。

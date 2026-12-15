# LifeQuest AI 開發規範
先讀 SPEC.md，引用 FR 編號。修改前列計畫、影響範圍與驗收；不擅自擴充。
- Controller 不寫 SQL；Facade 管業務；Repository 管資料；UI 不直接存取 DB。
- 不可弱化既有測試、刪除舊資料、修改已套用 migration、提交金鑰或 data/*.db。
- 新欄位新增 migration，先以舊資料測試。獎勵使用交易，禁止重複結算。
- 命令：npm run lint；npm test；npm start。禁止 git push；git commit 必須由使用者確認並執行。禁止 reset --hard、刪除資料庫。
- 回報修改檔、需求編號、測試結果、風險、人工驗收事項。未執行不可寫成已通過。

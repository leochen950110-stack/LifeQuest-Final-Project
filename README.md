# LifeQuest 人生冒險物語
本機單人奇幻 RPG 待辦系統。Windows 10/11，Node.js 22.13 或更新版本（推薦 22 LTS 或更新 LTS），不需 API key、npm install、網路服務。
## 啟動
1. 解壓縮整個資料夾。
2. 安裝 Node.js（https://nodejs.org/），重新開啟終端機，輸入 node -v 確認版本。
3. 雙擊 START.bat，或在專案根目錄輸入 npm start。
4. 開啟 http://127.0.0.1:3000；關閉終端機即停止。若埠已被占用，在 PowerShell 執行 $env:PORT=3001; npm start，再開 3001。
## 示範
更名→新增普通任務→完成→經驗 +50、金幣 +20→商店買晨曦之劍→背包裝備→查看角色力量與成就→新增傳說任務完成→升級→查看歷史與統計。關閉重啟驗證持久化。
## 測試
npm run lint；npm test（11 項測試）。測試不會更改正式 DB。初次啟動自動建立 data/lifequest.db；請在伺服器停止後備份該檔。SQLite experimental warning 在部分 Node 22 版本是正常提示。
## 文件
SPEC.md、AGENTS.md、docs/API.md、ER.md、ADR.md、review.md、GIT.md、automation-log.md、test-results.txt、期末報告及簡報、DEMO.md。
限制：本機單人，非公開部署；圖表採原生 CSS；登入指開啟系統的新日期，非帳號驗證。AI CLI 與 Git 學習證據需自行實際完成；提供的設定尚未在該 CLI 驗證。

## V2.0 世界冒險
完成任務獲得能量；在世界冒險選擇職業、挑戰森林，使用技能取得材料；背包可鍛造裝備（最高 +5）。戰鬥狀態與材料均存入 SQLite。原有 DB 可在停機後備份並複製至新版本 data/，啟動自動套用 003 migration。不要覆蓋原存檔。

> ⚠️ **注意**：這是從正在運行的專案中擷取出來的代碼庫，為了資料安全，一些環境變數設定已經被刪除，SQL 資料庫以及資料表的名稱有被修改或隱藏。

# NTU BIMEBA Backend (臺大生機系學會網站後端)

## 專案簡介
這裡是臺大生機系學會網站的後端代碼庫。負責處理包含帳號登入與權限管理、文件下載、系產借用申請、活動報名資訊等核心業務，並與前端進行 API 串接。本伺服器運行多種微服務，透過不同系統元件協作完成生機系學會所需要的各種行政自動化功能。

## 網頁後端運作方式
整個後端系統採用多服務共構架構，主要分為以下幾個部分運行：

1. **核心 API 伺服器 (Node.js + Express)**
   - 位於 `local_server/`，負責處理大部分的前後端互動與核心業務邏輯。
   - 包括 LINE 登入授權跳轉 (OAuth2)、JWT (JSON Web Token) 身份驗證、用戶資料查詢。
   - 提供系產管理、文件下載及申請作業等 API 路由 (如 `/api/legacy`, `/api/documents`, `/api/applications` 等)。

2. **管理員後台伺服器 (PHP)**
   - 位於 `local_server_php/`，監聽於 13800 埠口，提供生機系學會幹部專用的圖形化後台介面，用以管理預約、用戶權限與各項設定。

3. **Discord Bot 機器人服務 (Python)**
   - 位於 `discord_bot/` 目錄，透過 `discord.py` 撰寫。 
   - 負責串接後端即時推播系統。例如當學生在前端有新的系產預約或申請時，後端 API 將事件推播出去，再透過 Discord 機器人發送通知到特定的系學會 Discord 頻道，方便管理人員快速掌控。

4. **網路通道與代理 (Cloudflare Tunnel)**
   - 由於安全性與架構考量，我們使用 Cloudflare Tunnel (`cloudflared`) 將本地的 API 服務 (`bime_ba_api_tunnel_main`) 安全暴露到外網，無須於學校伺服器對外開啟特定防火牆連接埠，並能有效防禦惡意攻擊。

系統服務主要由 `tmux` Session 進行統一管理與監控。開發者可以透過 `start_local_server.sh` 以及 `start_discord_bot.sh` 載入設定好的環境變數（`env/setenv.sh`），並一鍵啟動所有背景服務。

## 使用的工具與技術棧
整個專案是一個複合型專案，共採用以下語言、框架與資料庫軟體：

### 伺服器語言與框架
*   **Node.js (Express)**: 負責處理主要對外的 HTTP/API 請求，具備高併發處理能力。
*   **PHP**: 負責處理後端管理系統。
*   **Python (Flask / discord.py)**: 負責連接 Discord bot 與系統輔助腳本等。
*   **Shell Scripting (Bash)**: 以 Shell script 封裝複雜的自動部署、環境變數載入與 `tmux` 啟動指令。

### 資料庫系統
*   **MySQL**: 主要關聯式資料庫，用於持久化儲存用戶資料、系產清單、預約狀態、文章等。
*   **Redis**: 快取記憶體資料庫。擔任微服務之間的訊息通道（Publish/Subscribe 機制，例如將 Node API 收到的預約先寫入 Redis，再連動後續處理），以及降低熱門請求的讀取延遲。

### 外部服務與第三方 API
*   **LINE Login API (LINE OAuth2)**: 負責會員登入與帳戶綁定，獲取學生 LINE ID 作為內部用戶身分識別。
*   **Discord API**: 作為內部審核與訊息通知終端。
*   **Cloudflare Zero Trust (Tunnel)**: 內網穿透服務，穩定對外提供 API 並阻擋無效請求。

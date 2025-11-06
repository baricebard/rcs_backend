## 專案概述

本倉庫實作一套「紅包」平台及其後台管理系統（envelope），包含多個模組（例如 `admin`、`api`、`backend`、`chat`、`pay`、`rcs` 等），功能涵蓋發放與搶紅包、聊天室/房間、支付整合與管理工具。

程式碼以 ThinkPHP 為基礎，並整合多個第三方 PHP 函式庫（用於驗證、檔案存儲、訊息推送、付款處理等）。

### 簡短說明（TL;DR）
- 名稱：envelope
- 目的：提供紅包管理的 Web 與 API 平台，並支援後台管理、支付與聊天室功能。
- 專案位置：倉庫根目錄，主要應用模組位於 `app/` 下。
---

## 技術棧
- 程式語言：PHP（`composer.json` 中定義為 "php": ">=5.6.0"；程式碼為 ThinkPHP 5.x 系列，建議在開發與生產環境使用 PHP 7.4+ 以取得更好效能與安全性）。
- 框架：ThinkPHP（TopThink，5.x 系列；專案包含 `thinkphp/` 並使用 `topthink/framework`）。
- 依賴管理：Composer（`composer.json`、`vendor/`）。
- 常見第三方套件（見 `composer.json`）：
	- `firebase/php-jwt`：JWT 驗證
	- `phpoffice/phpexcel`：Excel 匯入/匯出
	- `qiniu/php-sdk`：七牛雲存儲
	- `aliyuncs/oss-sdk-php`：阿里雲 OSS
	- `topthink/think-captcha`、`topthink/think-image`：ThinkPHP 的外掛
- 前端入口：`public/index.php`（部署時將 document root 指向 `public/`，搭配 PHP-FPM + Nginx 或 Apache）。

資料庫與資料檔
- `data/` 目錄下有多個 SQL 檔（例如 `250430_envelope.sql`），可作為資料表結構或初始資料匯入用。

建議
- 雖然 `composer.json` 支援 PHP >=5.6，實務上應以 PHP 7.4+ 為準以符合安全性與相容性需求。

---


## 架構與目錄說明
- 入口檔：`public/index.php`
- 應用模組：`app/` 下以模組劃分（例如 `admin`、`ag`、`agency`、`api`、`backend`、`chat`、`common`、`demo`、`envelope`、`install`、`pay`、`rcs`、`test`、`v1` 等），每個模組通常包含 `controller/`、`logic/`、`model/`、`view/`、`service/`、`validate/` 等目錄，遵循 ThinkPHP 的慣例。
- 設定檔：`app/config.php` 及各模組內的 `config.php`。
- 第三方擴充：`extend/` 與 `vendor/`。
- 執行時目錄：`runtime/`。

架構型態
- 屬於「模組化單體（modular monolith）」，模組在程式層被分離，但仍在同一 PHP process 中執行。

---


## 開發環境與快速上手
1. 安裝 PHP（建議 7.4+）、Composer，並準備 Web 伺服器（Nginx/Apache）或使用 PHP 內建伺服器做本地測試。
2. 在專案根目錄執行 `composer install` 以安裝相依套件。
3. 確保 `runtime/` 與 `upload/` 目錄存在且可寫（供快取與上傳使用）。
4. 匯入 `data/` 下的 SQL 檔以建立資料表與初始資料。
5. 在 `app/config.php` 或模組的 `config.php` 裡設定資料庫與環境變數（或使用環境變數 / .env 方式）。
6. 啟動伺服器並將文件根目錄（document root）指向 `public/`。

設定檔與檔案檢查清單：
- `composer.json` — 依賴清單
- `public/index.php` — 前端入口
- `app/config.php`、`app/database.php` — 應檢查的設定檔
- `data/*.sql` — 資料表結構與種子

---


## 程式碼慣例
- 新增程式碼建議遵循 PSR-12（視專案情況逐步導入）；但因倉庫歷史較久，避免未經同意的大幅自動格式化。
- PHP 檔案：使用 `<?php` 標記，檔案以 UTF-8（不含 BOM）。
- 命名慣例：
	- 類別：StudlyCaps（例如 MyServiceClass）
	- 方法/變數：camelCase（例如 getUserInfo）
	- 資料庫表：snake_case（符合 SQL 檔中的命名）
- 目錄佈局：邏輯與責任應保留在模組對應的資料夾（controller、logic、model、service、validate、view）。

靜態分析與檢查
- 可逐步加入 `phpcs`（PSR-12）、`phpstan` 或 `psalm`，但不要在未經 code review 的情況下進行全倉庫自動修正。

---


## 測試
- 倉庫根目錄存在 `phpunit.xml`，可使用 PHPUnit 撰寫與執行單元測試。
- 執行測試（常見）：`vendor/bin/phpunit`。
- 建議新增至少一個整合測試以覆蓋關鍵的支付流程與資料庫遷移。

---


## Git 工作流程與 Pull Request 規範
- 分支策略：以 `master` 為主分支，從 `master` 開出 feature 分支（例如 `feature/xxx`）或 hotfix 分支。
- Commit 風格：小而專注，建議採用約定式（Conventional Commits）或 `type(scope): message` 格式，例如 `feat(pay): add alipay callback`。
- PR 要求：包含變更說明、重要檔案清單、若有 DB migration 則說明遷移步驟與回滾計畫，並描述手動驗證步驟。
- Code review：合併前需至少一位 reviewer 批准。

---


## 部署與運維要點
- Web 伺服器文件根目錄應指向 `public/`。
- 確保 `runtime/` 與 `upload/` 對 Web Server 使用者可寫（權限設定）。
- 使用環境專屬的設定檔或環境變數，不要將金鑰/密碼等敏感資訊提交至原始碼庫；建議使用秘密管理工具或 CI 的機密變數。

---


## 安全與合規
- 支付相關流程務必嚴格處理：驗證回調來源、檢查簽名、避免記錄完整的支付或敏感資訊。
- 生產環境必須使用 TLS（HTTPS）。
- 定期輪換並保護第三方服務金鑰（如七牛、阿里雲、支付金鑰等）。

---


## 外部服務與整合
- 支付：`extend/alipay/` 與 `pay/` 模組包含支付相關實作；請確認通知（callback）URL 與簽名檢查流程正確。
- 儲存：包含七牛（Qiniu）與阿里雲 OSS 的 SDK，請將憑證妥善保管並從 repo 排除。
- 訊息：`rcs` 模組用於與 Google RCS（或其他短訊/通知服務）互動（見 README 註記）。

---


## 變更提案與自動化助理
- 若要提出設計或架構變更，請參閱並遵循 `openspec/AGENTS.md` 的 OpenSpec 指引—在提出提案或重大變更時應打開該檔案。
- 變更提案應包含：
	- 變更理由與摘要（包含 API 或 DB 的擬議變更）
	- 遷移步驟與回滾計畫
	- 測試與驗證清單

---


## 新成員上手檢查表
1. Clone 倉庫到本機。
2. 在專案根目錄執行 `composer install`。
3. 複製範例設定檔（若有）並設定資料庫連線資訊。
4. 匯入 `data/*.sql` 到本地資料庫。
5. 確認 `runtime/` 與 `upload/` 存在且具寫入權限。
6. 啟動本地伺服器並以 `public/` 為文件根目錄，開啟 `http://localhost/` 測試。
7. 執行 `vendor/bin/phpunit` 確認測試（若有）。

---


## 常用檔案與入口
- `public/index.php` — 前端入口檔
- `app/` — 應用模組目錄
- `data/*.sql` — 資料表結構與種子檔
- `composer.json` — 套件相依清單
- `phpunit.xml` — 測試設定
- `openspec/AGENTS.md` — AI 助手與變更提案的操作指引

---

若需要，我可以：
- 將本檔案（或其他 OpenSpec 檔）完整整理為中文版本（已完成此翻譯）。
- 新增簡單的 CI 設定（例如 GitHub Actions）於 `.github/workflows/`，用於在 PR 上執行 `composer install`、`phpcs`、`phpunit`。
- 產生 `CONTRIBUTING.md` 或 PR 範本以統一流程。

（假設說明：`composer.json` 指示 PHP >=5.6 且使用 ThinkPHP 5.x；實務上建議以 PHP 7.4+ 為目標環境，如需嚴格支援 PHP 5.x，請告知以便調整建議。）

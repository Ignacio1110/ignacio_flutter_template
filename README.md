# Ignacio Flutter Template

Flutter 專案骨架，基於 Clean Architecture + BLoC 模式。

## 使用方式

### 1. 從 Template 建立新專案

GitHub → **Use this template** → Create new repository

或手動複製：

```bash
git clone https://github.com/your-org/ignacio_flutter_template.git my_new_app
cd my_new_app
rm -rf .git
git init
```

### 2. 全域替換 package name

將所有檔案中的 `my_app` 替換為你的專案名稱：

```bash
# macOS
grep -rl 'my_app' lib/ test/ pubspec.yaml | xargs sed -i '' 's/my_app/your_app_name/g'

# Linux
grep -rl 'my_app' lib/ test/ pubspec.yaml | xargs sed -i 's/my_app/your_app_name/g'
```

同時更新 `pubspec.yaml` 中的 `name:` 欄位。

### 3. 設定環境

```bash
# 複製 .env 範例
cp .env.example .env
# 編輯 .env，填入你的 API base URL

# 設定 Firebase（會產生 firebase_options_dev.dart / firebase_options_prod.dart）
flutterfire configure

# 安裝依賴 + code gen
make init
```

### 4. 更新 entry points

編輯 `lib/main_dev.dart` 和 `lib/main_prod.dart`，import 正確的 Firebase options。

### 5. 開始開發

```bash
make run_dev_debug
```

## 專案結構

```
lib/
├── app/                        # App widget, config
│   ├── app_config.dart
│   └── view/app.dart
├── bootstrap.dart              # App initialization
├── core/                       # Shared infrastructure
│   ├── config/                 # Environment variables (envied)
│   ├── di/                     # Dependency injection
│   ├── exceptions/             # ApiException + DioErrorHandler
│   ├── http_service/           # Dio, Retrofit API, DTOs
│   ├── l10n/                   # i18n (Slang)
│   ├── routes/                 # GoRouter
│   └── utils/                  # Logger
├── features/                   # Feature modules
│   └── _example/               # ← 完整範例，複製此目錄開始新 feature
├── main_dev.dart               # Dev entry point
└── main_prod.dart              # Prod entry point
```

## 新增 Feature

1. 複製 `lib/features/_example/` → `lib/features/your_feature/`
2. 全域替換 `Example` → `YourFeature`、`example` → `your_feature`
3. 在 `core/routes/app_router.dart` 加入路由
4. 在 `core/di/repository_provider.dart` 註冊 repository 和 BLoC（如果是全域的）
5. 執行 `make build_runner`（如果有新的 DTO）

## 常用指令

| 指令 | 說明 |
|------|------|
| `make init` | 安裝依賴 + code gen |
| `make build_runner` | 執行 build_runner |
| `make slang` | 產生 i18n 檔案 |
| `make run_dev_debug` | 啟動 dev 版本 |
| `make check_all_before_commit` | 提交前完整檢查 |
| `make run_unit_test` | 執行測試 |

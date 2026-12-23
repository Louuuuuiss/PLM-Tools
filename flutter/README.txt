PLM 工時 Flutter 版（iOS / Android 共用）
介面與功能與網頁版相同，網路請求由 App 直接送出，不受瀏覽器 CORS 限制。

建置方式（需要電腦）：
1. 安裝 Flutter SDK：https://docs.flutter.dev/get-started/install
2. 在此資料夾執行：flutter create . --project-name plm_tools
   （會補上 android/ios 平台資料夾，不會覆蓋 lib/main.dart 與 assets）
3. flutter pub get
4. Android：flutter build apk --release
   產出 build/app/outputs/flutter-apk/app-release.apk，傳到手機安裝。
5. iOS：需要 Mac + Xcode，flutter build ios --release 後用 Xcode 簽名安裝；
   免費 Apple ID 簽名 7 天到期需重裝，付費開發者帳號可 TestFlight 發佈。

帳號密碼只存在手機 App 的本機儲存，不經過任何中繼伺服器。

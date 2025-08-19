# MikBill Starter

Generated: 2025-08-19T14:11:00.584202Z

## Struktur
- mikbill_client_flutter/ : Flutter client demo app
- backend_mikbill/ : Placeholder backend
- .github/workflows/build-mikbill-apk.yml : Workflow GitHub Actions

## Build via GitHub Actions
1. Buat repo GitHub, upload isi folder ini
2. Tab Actions -> jalankan workflow "Build MikBill APK"
3. Unduh artifact "mikbill-client-apk" -> berisi app-release.apk (universal)

## Build lokal
```
cd mikbill_client_flutter
flutter pub get
flutter build apk --release
```

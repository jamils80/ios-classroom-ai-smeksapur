# Manajemen Classroom AI — iOS Installer (.ipa)
**SMK Negeri 1 Purwoasri Kabupaten Kediri**

Aplikasi wrapper iOS (SwiftUI + `WKWebView`) untuk mengakses sistem [Manajemen Classroom AI](https://github.com/jamils80/manajemen-classroom-ai) secara langsung di iPhone/iPad dalam format **`.ipa`**, dilengkapi ikon khusus bertema Classroom dan logo **SMK Negeri 1 Purwoasri Kabupaten Kediri**.

## Struktur Repositori
- `ClassroomAISmeksapur/` — Kode sumber SwiftUI (`ClassroomAISmeksapurApp.swift`, `ContentView.swift`), konfigurasi `Info.plist`, serta aset ikon (`AppIcon.appiconset`) dan logo sekolah (`SchoolLogo.imageset`).
- `project.yml` — Konfigurasi XcodeGen untuk menghasilkan proyek Xcode secara otomatis.
- `.github/workflows/build-ipa.yml` — Pipeline CI/CD GitHub Actions (macOS runner) untuk mengompilasi kode menjadi file **`ClassroomAI-SMKN1Purwoasri.ipa`** siap instal (via AltStore, Sideloadly, TrollStore, atau Scarlet).

## Cara Menghasilkan File `.ipa` Otomatis di GitHub
1. Buat repositori baru di GitHub (misalnya: `jamils80/ios-classroom-ai-smeksapur`) dan unggah seluruh isi folder ini.
2. Buka tab **Actions** $\rightarrow$ pilih workflow **Build iOS IPA (Classroom AI SMKN 1 Purwoasri)** $\rightarrow$ klik **Run workflow**.
3. Setelah selesai (~2 menit), unduh file **`ClassroomAI-SMKN1Purwoasri.ipa`** pada bagian **Artifacts** atau **Releases**.
4. Instal file `.ipa` tersebut ke iPhone menggunakan **Sideloadly**, **AltStore**, **TrollStore**, atau **Scarlet**.

# PixelExperience 11 Plus (UNOFFICIAL) for au LG isai LGL22

au LG isai LGL22 (`lgl22` / `g2_jp_kdi`, Snapdragon 800 / MSM8974) 向けの非公式 **PixelExperience 11 Plus (Android 11)** ビルドです。

## ダウンロード / Download
[Releases](../../releases) から以下をダウンロードしてください：
- `PixelExperience_Plus_lgl22-11.0-20261216-1819-UNOFFICIAL.zip` (ROM 本体)
- `lgl22-zram-1.5gb.zip` (任意：Magisk 用 1.5GB LZ4 zRAM 最適化モジュール)

## 主な修正・対応内容 / Key Fixes
- **リア LED NULL ポインタパニック修正** (`drivers/leds/leds-qpnp.c`): LGL22 には背面ボタン LED が存在しないため `set_kpdbl_pattern()` に NULL チェックを追加
- **カメラ上下反転修正** (`msm8974-lge-camera.dtsi`): `qcom,mount-angle` を `270` に修正
- **バッテリー・充電対応**: `CONFIG_QPNP_CHARGER=y`、`max17048` の DT パース修正
- **Android 11 カーネル要件**: 64-bit binder、`CONFIG_SECCOMP=y`、`CONFIG_QUOTA=y`、`CONFIG_RD_XZ=y`
- **MSM8974 HAL 移植**: LineageOS 18.1 の `hardware/qcom-caf/msm8974` (`display` / `memtrack` / `media` / `audio`) を適用

## 導入手順 / Installation
> **注意**: 事前に TWRP でフルバックアップを取ってください。自己責任でお願いします。

1. **CAF ブートスタック**: LGL22 向けの `bootstack-l22-CAF-signed.zip`（特に CAF 用 `modem`）が導入されている環境を推奨します。
2. TWRP で **Wipe → Factory Reset**
3. **Install** から `PixelExperience_Plus_lgl22-...zip` をフラッシュ
4. **Reboot → System**（※TWRP の「Install TWRP App?」が出た場合は必ず **Do Not Install** を選択してください。TWRP App が `/system/priv-app` に入ると Android 11 の権限チェックで起動しなくなります）

## 初回起動後の既知の注意点 / Known Issues & Workarounds
- **ライブ壁紙のクラッシュ**: 32-bit GPU 非対応の Pixel ライブ壁紙がクラッシュする場合は、ADB から無効化してください：
  ```bash
  adb shell pm disable-user --user 0 com.breel.wallpapers20
  ```
- **キーボード**: 内蔵 Gboard が 64-bit 専用のため表示されない場合は、OpenBoard 等の 32-bit 対応キーボードまたは Play ストアから Gboard を導入してください。
- **Play ストア**: 初期内蔵バージョンが古いため、Wi-Fi 接続で自動更新されるのを待つか、新しい Google Play ストア APK で上書き更新してください。
- **Magisk (root)**: LGL22 のブートローダーは Bump 署名が必須です。Magisk v27.0 等でパッチ後、末尾に LG Bump 署名を付与してから `boot` に焼いてください。
- **FeliCa / おサイフケータイ**: 非対応

## クレジット / Credits
- PixelExperience Team
- LineageOS Team (`android_device_lge_g2-common`, `android_kernel_lge_msm8974`)
- TheMuppets (`proprietary_vendor_lge`)

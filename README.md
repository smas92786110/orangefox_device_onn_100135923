# OrangeFox Recovery Device Tree â€” Walmart onn. 8" Tablet 2024 (`100135923` / `t302aa`)

Unofficial Stage-1 OrangeFox Recovery (`fox_12.1`) device tree and GitHub Actions CI builder for the **Walmart onn. 8" Tablet (2024)** (`SKU: 100135923`, board `t302aa`, MediaTek `MT6768`/`MT8786`, kernel `4.19.191`).

## Hardware Profile (Extracted from Stock `boot_a.bin` `TTA.19demo`)
- **SoC**: MediaTek `MT6768` / `MT8786` (`arm64-v8a`)
- **Boot layout**: A/B Boot-as-Recovery, Boot Image Header v2 (`32 MB` `boot_a`, no dedicated `recovery` partition, `vendor_boot`/`init_boot` unused)
- **Display / Touch**: `800Ã—1280` @ `180 dpi`, built-in `jadard-touchscreen` kernel driver
- **Dynamic Partitions**: `super` (`6.31 GiB`), `/metadata` on `/dev/block/by-name/md_udc`
- **USB Controller**: `musb-hdrc`

## Build on GitHub Actions
1. Push this repository to GitHub.
2. Open **Actions** â†’ **Build OrangeFox Recovery (onn 100135923)** â†’ **Run workflow**.
3. Keep defaults (`ORANGEFOX_BRANCH: 12.1`, `BUILD_TARGET: adbd bootimage`) and start the run.
4. Download the `OrangeFox-onn-100135923-12.1` artifact (`boot.img`, `OrangeFox-*.zip`, `SHA256SUMS.txt`).

## Safe Testing (Non-Destructive First)
```powershell
fastboot boot boot.img
```
> **Note**: Because this is a Boot-as-Recovery device, permanently flashing OrangeFox replaces `boot_a`. If you use **APatch**, re-patch the OrangeFox `boot.img` with APatch before flashing to `boot_a` so both root and OrangeFox stay intact.

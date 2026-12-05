# CExcel Pro — Office Web Add-in

Hosting tĩnh chính thức cho **CExcel Pro** tại: https://cuongnguyendau.github.io/cexcel-pro

> **Yêu cầu:** Microsoft 365 hoặc Excel 2021 trở lên (Windows), đã bật *Connected Experiences* trong Trust Center.

## Cách 1: Cài đặt bằng file .exe (Khuyên dùng)
1. Tải và chạy [`CExcelPro-Setup.exe`](./CExcelPro-Setup.exe) (tự động thiết lập file kích hoạt, thư mục chia sẻ & Registry, hỗ trợ gỡ 1-click trong **Windows Settings → Apps** hoặc **Control Panel**).
2. Khi cài xong, tích chọn **"Mở Excel kèm CExcel Pro ngay"** (hoặc mở lối tắt **Mở Excel kèm CExcel Pro** trên Desktop) để thấy tab **CExcel Pro** ngay lập tức.
3. Để tab **CExcel Pro** hiện cố định trên mọi file Excel khác (chỉ làm 1 lần): vào **Home / Insert → Add-ins → More Add-ins → SHARED FOLDER → CExcel Pro → Add**.

## Cách 2: Cài đặt nhanh bằng script .bat
1. Tải 2 file [`manifest.xml`](./manifest.xml) và [`CaiDat-CExcelPro.bat`](./CaiDat-CExcelPro.bat) về cùng thư mục.
2. Chuột phải `CaiDat-CExcelPro.bat` → **Run as administrator**.
3. Mở Microsoft Excel → **Home / Insert → Add-ins → More Add-ins → Shared Folder → CExcel Pro → Add**.

Hoặc trên **Excel Web**: **Home → Add-ins → More Add-ins → My Add-ins → Upload My Add-in** → chọn `manifest.xml`.

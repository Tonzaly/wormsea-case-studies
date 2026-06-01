# Wormsea Consulting — M-Concrete API Gateway Portfolio

พอร์ตโฟลิโอเชิงธุรกิจ (executive / client-facing) สำหรับโครงการ **M-Concrete Enterprise API Gateway & Digital Partner Platform**

## ไฟล์ในรีโป

| ไฟล์ | คำอธิบาย |
|---|---|
| `PORTFOLIO_MCONCRETE_FINAL.md` | **พอร์ตโฟลิโอฉบับสมบูรณ์** (ฝังภาพ, พร้อม export PDF) |
| `PORTFOLIO_MCONCRETE_LINKEDIN_CAROUSEL.md` | สคริปต์ 10 สไลด์สำหรับ LinkedIn carousel |
| `index.html` | หน้า gallery รวมภาพประกอบทั้งหมด |
| `visual-1..7-*.html` | ซอร์สของภาพประกอบแต่ละชิ้น (HTML/CSS) |
| `visual-png/` | ภาพประกอบที่ export แล้ว (PNG 2x, กว้าง 1080px) |
| `tools/export-png.mjs` | สคริปต์แปลง `visual-*.html` → PNG (Node + puppeteer-core) |
| `tools/export-png.ps1` | ทางเลือก: แปลงด้วย Chrome headless (PowerShell) |

## สร้างภาพใหม่หลังแก้ HTML

```bash
cd tools && npm install     # ครั้งแรกเท่านั้น
node tools/export-png.mjs    # รันจาก root ของโฟลเดอร์นี้
```

## Export เป็น PDF

เปิด `PORTFOLIO_MCONCRETE_FINAL.md` ด้วย VS Code ส่วนขยาย *Markdown PDF* หรือ Print → Save as PDF
(ภาพเป็นไฟล์ในเครื่อง export ได้ออฟไลน์ ยกเว้น Mermaid diagram หน้า Architecture)

---

🌊 **Wormsea Consulting** · wormsea.com · patchara.anugulsablert@gmail.com

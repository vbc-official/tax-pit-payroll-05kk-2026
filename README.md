# Tính khấu trừ Thuế TNCN biểu 5 bậc (15,5tr/6,2tr) và lập 05/KK-TNCN

> **Nhóm chuyên môn:** Thuế & Kế toán Doanh nghiệp 2026 | **Kho độc lập:** `vbc-official/tax-pit-payroll-05kk-2026` | **Giấy phép:** MIT

Tính thuế TNCN từ tiền lương, tiền công năm 2026 theo mức giảm trừ gia cảnh mới (15,5 triệu/tháng cho bản thân và 6,2 triệu/tháng cho mỗi người phụ thuộc) và biểu thuế lũy tiến 5 bậc, lập tờ khai 05/KK-TNCN đúng hạn.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Tính khấu trừ Thuế TNCN biểu 5 bậc (15,5tr/6,2tr) và lập 05/KK-TNCN** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Tính lương và khấu trừ thuế TNCN hàng tháng cho người lao động ký hợp đồng lao động từ 3 tháng trở lên và lao động vãng lai trong năm 2026.
- Lập Tờ khai khấu trừ thuế TNCN Mẫu 05/KK-TNCN định kỳ tháng hoặc quý.
- Cập nhật công thức tính lương trên Excel/ERP khi chuyển đổi sang mức giảm trừ gia cảnh 15,5 triệu / 6,2 triệu và biểu thuế 5 bậc.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `tax-pit-payroll-05kk-2026` để thực hiện: Tính khấu trừ Thuế TNCN biểu 5 bậc (15,5tr/6,2tr) và lập 05/KK-TNCN."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Tính khấu trừ Thuế TNCN biểu 5 bậc (15,5tr/6,2tr) và lập 05/KK-TNCN."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Tính khấu trừ Thuế TNCN biểu 5 bậc (15,5tr/6,2tr) và lập 05/KK-TNCN."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Nghị quyết của Ủy ban Thường vụ Quốc hội về điều chỉnh mức giảm trừ gia cảnh của thuế TNCN (15,5 triệu đồng/tháng cho người nộp thuế, 6,2 triệu đồng/tháng cho mỗi người phụ thuộc).
- Luật Thuế TNCN sửa đổi áp dụng biểu thuế lũy tiến từng phần rút gọn còn 5 bậc (5%, 10%, 20%, 30%, 35% hoặc theo ngưỡng bậc mới quy định từ kỳ tính thuế 2026).
- Thông tư 80/2021/TT-BTC và các văn bản hướng dẫn mẫu biểu tờ khai 05/KK-TNCN.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Bảng lương & phụ cấp chi trả** | Tổng thu nhập chi trả thực tế trong kỳ, tách riêng các khoản miễn thuế (ăn ca, điện thoại, trang phục theo định mức). |
| **Danh sách người phụ thuộc** | Số lượng người phụ thuộc đã đăng ký thành công mã số thuế/định danh và thời gian bắt đầu/kết thúc giảm trừ. |
| **Bảo hiểm bắt buộc** | Phần BHXH, BHYT, BHTN người lao động phải đóng (10,5% trên lương đóng bảo hiểm). |
| **Hồ sơ lao động vãng lai** | Danh sách cá nhân không ký HĐLĐ hoặc HĐLĐ < 3 tháng có tổng mức chi trả >= 2 triệu đồng/lần và bản cam kết 08/CK-TNCN (nếu có). |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Bảng lương & phụ cấp chi trả": "<Tổng thu nhập chi trả thực tế trong kỳ, tách riê>",
  "Danh sách người phụ thuộc": "<Số lượng người phụ thuộc đã đăng ký thành công m>",
  "Bảo hiểm bắt buộc": "<Phần BHXH, BHYT, BHTN người lao động phải đóng (>",
  "Hồ sơ lao động vãng lai": "<Danh sách cá nhân không ký HĐLĐ hoặc HĐLĐ < 3 th>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Xác định Thu nhập chịu thuế và các khoản miễn thuế
  - Tổng hợp thu nhập thực trả trong tháng (lương chính, thưởng, hoa hồng, phụ cấp).
  - Loại trừ các khoản không tính vào thu nhập chịu thuế TNCN: phụ cấp ăn trưa/giữa ca, phụ cấp điện thoại, công tác phí, trang phục trong định mức quy định.

### Bước 2: Tính các khoản giảm trừ gia cảnh 2026 và bảo hiểm
  - Áp dụng giảm trừ bản thân: 15.500.000 đồng/tháng.
  - Áp dụng giảm trừ người phụ thuộc: 6.200.000 đồng/người/tháng (chỉ tính cho người phụ thuộc đã đăng ký hợp lệ), cộng các khoản BHXH/BHYT/BHTN 10,5% và đóng góp từ thiện hợp lệ.

### Bước 3: Tính thuế TNCN theo biểu 5 bậc hoặc khấu trừ 10%
  - Với HĐLĐ >= 3 tháng (cá nhân cư trú): Thu nhập tính thuế = Thu nhập chịu thuế - Tổng các khoản giảm trừ; áp dụng biểu thuế lũy tiến 5 bậc.
  - Với HĐLĐ < 3 tháng hoặc không ký HĐLĐ chi trả >= 2.000.000 đồng/lần: khấu trừ 10% (trừ khi cá nhân có cam kết 08/CK-TNCN đủ điều kiện và đã có MST).

### Bước 4: Lập Tờ khai Mẫu 05/KK-TNCN theo kỳ tháng hoặc quý
  - Tổng hợp số lượng lao động, tổng thu nhập chịu thuế và tổng số thuế đã khấu trừ vào các chỉ tiêu [16] đến [33] trên Mẫu 05/KK-TNCN.
  - Lưu ý: Nếu trong tháng/quý KHÔNG phát sinh khấu trừ thuế TNCN của bất kỳ cá nhân nào thì không phải nộp tờ khai 05/KK-TNCN kỳ đó.

### Bước 5: Nộp tiền thuế và cấp chứng từ khấu trừ điện tử
  - Nộp tiền thuế TNCN vào NSNN (tiểu mục 1001) đúng hạn ngày 20 tháng sau (khai tháng) hoặc ngày cuối tháng đầu quý sau (khai quý).
  - Phát hành Chứng từ khấu trừ thuế TNCN điện tử cho các cá nhân vãng lai bị khấu trừ 10% hoặc người lao động nghỉ việc có yêu cầu.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Thu nhập tính thuế = Thu nhập chịu thuế - (15.500.000 + 6.200.000 x Số NPT + Bảo hiểm bắt buộc 10,5% + Quỹ hưu trí tự nguyện/Từ thiện hợp lệ).
- Cá nhân cư trú không ký HĐLĐ hoặc HĐLĐ < 3 tháng: Khấu trừ 10% cho mỗi lần chi trả >= 2.000.000 đồng.
- Cá nhân không cư trú tại Việt Nam: Khấu trừ thuế suất toàn phần 20% trên thu nhập phát sinh tại Việt Nam.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Vẫn áp dụng mức giảm trừ cũ 11 triệu / 4,4 triệu và biểu thuế 7 bậc cũ cho kỳ lương năm 2026.
- [!] Nhận bản cam kết 08/CK-TNCN của lao động thời vụ nhưng cá nhân đó chưa có mã số thuế (hoặc thu nhập nơi khác) khiến cam kết vô hiệu.
- [!] Quên tính thuế TNCN cho các khoản phúc lợi chi trực tiếp bằng tiền hoặc hiện vật cho cá nhân cụ thể (vé máy bay khứ hồi, tiền thuê nhà vượt 15% tổng thu nhập chịu thuế).

### Checklist đầu ra bắt buộc
- [ ] Bảng tính lương và khấu trừ thuế TNCN chi tiết từng nhân viên (áp dụng 15,5tr/6,2tr và biểu 5 bậc).
- [ ] Tờ khai 05/KK-TNCN (XML/PDF) khớp với tổng thuế khấu trừ trên bảng lương.
- [ ] Danh sách người phụ thuộc hợp lệ và bản cam kết 08/CK-TNCN đã kiểm tra điều kiện.
- [ ] Chứng từ nộp NSNN tiểu mục 1001 và chứng từ khấu trừ thuế TNCN điện tử đã cấp.

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/tax-pit-payroll-05kk-2026.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\tax-pit-payroll-05kk-2026` (Windows) hoặc `~/.gemini/config/plugins/tax-pit-payroll-05kk-2026` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/tax-pit-payroll-05kk-2026/` vào `.agents/skills/tax-pit-payroll-05kk-2026` hoặc `.claude/skills/tax-pit-payroll-05kk-2026`.

### Cấu trúc tệp trong Repository
```text
tax-pit-payroll-05kk-2026/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/tax-pit-payroll-05kk-2026/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).

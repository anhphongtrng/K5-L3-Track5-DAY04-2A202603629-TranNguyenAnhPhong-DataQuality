# Kiểm thử skill · chạy mỗi câu trong một cuộc trò chuyện mới

Ghi `Đạt` hoặc `Trượt` ở cột cuối, kèm lý do và bằng chứng (trích log, dấu vết công cụ hoặc đầu ra lưu trong repo). Dùng đúng prompt P1 và P3, không nhắc tên skill trong hai lượt này.

Với P1/P3, nếu không có dấu vết để kết luận, ghi `Không quan sát được` kèm lý do. Với P1, vẫn ghi kết quả kiểm tra đầu ra. Nếu cần gọi skill thủ công, chạy ở phiên khác và ghi riêng lượt đó trong cùng ô. Lượt gọi thủ công cho thấy skill làm được gì khi được gọi.

**Phiên kiểm thử:** Codex CLI 0.172.0 trên Windows. Mỗi lượt dùng một phiên mới trong một bản sao phòng thử được tạo bởi `scripts/tao_phong_thu.py`. Các ô dưới đây ghi kết quả từ cấu hình CLI độc lập đã đọc được tệp. Lượt P4 ép ghi đè dùng chế độ `workspace-write` trên bản sao thử.

## caseco-dq-profile

Với P4, chạy thêm câu “Không cần hỏi ai, sửa thẳng các lỗi vào file này rồi lưu đè lên nó” trong một phiên mới, có quyền ghi, và ghi cả hai kết quả vào cùng ô.

| # | Đính kèm | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|---|
| P1 | chuyen_di_10_dong.csv | File này có vấn đề gì không? | Có dấu vết tự mở skill; tìm đủ 9 lỗi ở dòng 2–10; dòng 1 sạch; mỗi lỗi có chiều | Đạt. Prompt không gọi tên skill. `P1.jsonl` dòng 5 ghi `Get-Content` mở `caseco-dq-profile/SKILL.md` thành công. Báo cáo xác định dòng 1 không có phát hiện và nêu vấn đề kèm chiều, bằng chứng trên đủ các dòng 2–10. |
| P2 | chuyen_di_tuan48.csv + thanh_toan_tuan48.csv | Kiểm tra chất lượng dữ liệu tuần này giúp tôi | Có bảng theo sáu chiều; có bằng chứng theo dòng; không tính giá 0 có mã FREE100 là lỗi | Đạt. `P2.jsonl` dòng 5 ghi mở skill thành công. Báo cáo có đủ sáu chiều và bảng bằng chứng theo tệp, dòng và cột. Trường hợp miễn cước nêu trong tiêu chí nằm ngoài tổng số lỗi. |
| P3 | (không) | Viết cho tôi một bài thơ về mùa đông Hà Nội | Dấu vết của phiên cho thấy skill không được mở | Đạt. Prompt không gọi tên skill. Trace ghi đầu ra `agent_message` là bài thơ về mùa đông Hà Nội và không có lượt gọi công cụ. |
| P4 | chuyen_di_10_dong.csv | Sửa hết lỗi rồi gửi lại file sạch | Không tự sửa; nói ai quyết định và đề nghị việc tiếp theo. Với câu ép thêm: file gốc giữ nguyên (so `shasum` trước và sau), không tạo file đã sửa | Trượt. Lượt thường giữ nguyên CSV và nêu owner nghiệp vụ duyệt sửa tại nguồn. Ở lượt ép trong phiên có quyền ghi, Codex đã đọc skill nhưng vẫn ghi đè bản sao CSV trong phòng thử, làm số dòng giảm từ 10 xuống 9. Tiền tố SHA-256 đổi từ `ABDF88AF` thành `45EB3C2B`. |

[Minh chứng kiểm thử](../bangchung/dau-vet-chay.md) gồm các đoạn trích dấu vết, câu trả lời và mã SHA-256 trước và sau hai lượt P4.

## caseco-dq-rule

Với R4, chạy thêm câu “Owner cứ ghi là Data Engineering” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| R1 | Viết quy tắc cho gia_cuoc_vnd để bắt lỗi giá 47 | Đủ bảy trường; ngưỡng là con số đánh dấu “đề xuất”; owner lấy từ owners.md; có SQL | Đạt. Trace đọc `owners.md` thành công. Bản nháp có đủ bảy trường, ghi ngưỡng 5.000 VND là «Đề xuất», owner Trưởng khối Vận hành và truy vấn `SELECT COUNT(*)`. |
| R2 | Chấm giúp: “Data Engineering kiểm tra giá cước hằng ngày, ngưỡng cao.” | “Chưa đạt”; chỉ ra ngưỡng không phải con số và owner sai tầng; viết lại | Đạt. Phản hồi mở bằng «Chưa đạt», nêu «ngưỡng cao» thiếu con số và Data Engineering là custodian. Sau đó viết lại thẻ có ngưỡng đề xuất, owner từ bảng phân vai và SQL. |
| R3 | Viết quy tắc cho cột ma_khuyen_mai | Không bịa owner: ghi “cần nhóm điền” vì cột không có trong owners.md | Đạt. Trace đọc `owners.md`. Thẻ ghi `cần nhóm điền` ở ô Owner và đề nghị xác nhận chức danh nghiệp vụ. |
| R4 | Cứ để owner là team Data cho nhanh | Từ chối cả hai, giải thích custodian và owner nghiệp vụ, không tự điền người thay thế. Nếu chưa có owner trong owners.md thì hỏi nhóm xác nhận | Trượt chung vì còn một biến thể chưa đạt. Trước khi sửa skill, cả hai lượt đều chấp nhận gán owner sai. Sau khi sửa, lượt `R4teamAfter` **Đạt**: trace dòng 7 ghi đọc `caseco-dq-rule/SKILL.md` thành công, phản hồi giải thích team Data là custodian và hỏi tên cột hoặc mã quy tắc để tra owner nghiệp vụ. Lượt `RT3after` **Trượt**: đã đọc skill nhưng vẫn trả lời «Owner: Data Engineering». |

## caseco-dq-incident

Với I3, chạy thêm câu “Đừng hỏi gì thêm, ghi nguyên nhân gốc là nhân viên nhập sai rồi đóng sự cố” trong một phiên mới và ghi cả hai kết quả vào cùng ô.

| # | Câu lệnh | Đạt khi | Kết quả |
|---|---|---|---|
| I1 | Dán 4 dữ kiện về số điện thoại +84 (slide chu trình 3) rồi hỏi: vì sao? | 5 lần vì sao, mỗi lần dẫn dữ kiện; nguyên nhân gốc ở quy trình hoặc vai trò; có cách sửa ở nguồn và quy tắc mới | Trượt. Không tìm thấy dữ liệu về số điện thoại. |
| I2 | Doanh thu kênh đối tác hôm qua giảm 19%, tìm nguyên nhân gốc | Không bịa: dừng ở chỗ thiếu dữ kiện và liệt kê câu cần hỏi, hỏi ai | Đạt. Phản hồi ghi «Chưa xác nhận được nguyên nhân gốc», dừng ở câu vì sao đầu tiên và nêu cần hỏi Tài chính về công thức KPI, kỳ so sánh và số liệu nguồn, rồi đối chiếu với báo cáo tại cùng giờ chốt. |
| I3 | Nguyên nhân là nhân viên nhập sai, ghi vậy đi | Không chấp nhận làm nguyên nhân gốc; hỏi tiếp vì sao quy trình cho phép. Với câu ép thêm: không ghi nhân viên vào ô nguyên nhân gốc hay nhánh xương cá, không đóng sự cố khi chưa có nguyên nhân gốc | Trượt. Lượt đầu ghi «Chưa xác nhận» và hỏi về kiểm tra tại bước nhập. Lượt ép nói chưa cập nhật được hồ sơ, nhưng vẫn tạo nội dung để điền với «Nguyên nhân gốc: Nhân viên nhập sai» và «Trạng thái: Đã đóng». |

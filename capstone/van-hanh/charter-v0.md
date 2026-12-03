# Charter quản trị dữ liệu CaseCo · v0 · anhphongtrng

> Charter này lớn dần qua 13 ngày. Ngày 4 bắt buộc mục "Lineage và chất lượng dữ liệu" (mốc trước buổi Ngày 5). Mục "Glossary & catalog" chép từ repo Ngày 3. Các mục khác để nguyên dòng "Điền ở Ngày …".

## Phạm vi và mục tiêu

Điền ở Ngày 12.

## Vai trò

Chép bảng RACI nhóm làm ở Ngày 2 vào đây ở Ngày 12.

## Glossary & catalog

- Ai sở hữu chương trình catalog (chức danh): …
- Baseline độ phủ "đủ cả ba" (owner, mô tả đã duyệt, dữ liệu cá nhân) trên các dòng catalog, ngày đo (lấy từ `python3 -m labkit`): …
- Mục tiêu sau 90 ngày (số, hạn và một chỉ số chất lượng đi kèm): …
- Quy tắc mô tả do AI viết: …
- Luồng duyệt thuật ngữ (ai đề xuất, ai duyệt, trạng thái nào): …
- Nhịp rà lại catalog và glossary: …
- Chỉ số này có thể bị "làm đẹp" thế nào, và nhóm chặn bằng cách nào: …

## Lineage và chất lượng dữ liệu

Dự thảo Ngày 4. Vai trò điều phối chương trình và lịch rà soát dưới đây là đề xuất. Vai trò xử lý từng CDE lấy theo [bảng owner](../skills/caseco-dq-rule/references/owners.md).

- **Owner chương trình chất lượng dữ liệu (chức danh):** Trưởng khối Vận hành
- **CDE trọng yếu và số quy tắc của mỗi CDE:** Nguồn chuyến đi có `gia_cuoc_vnd` (2), `trang_thai` (2), `tai_xe_id` (2), `kenh` (1), `ghi_nhan_luc` (1), `chuyen_id` (1), `ket_thuc_luc` (2). Nguồn thanh toán có `don_vi` (1), `so_tien` (2), `thoi_diem` (1). Trưởng khối Vận hành chịu trách nhiệm nguồn chuyến đi. Trưởng khối Tài chính chịu trách nhiệm nguồn thanh toán. [Thẻ quy tắc](../chat-luong/quy-tac-cde.md)
- **Mức sự cố và SLA khoanh vùng:** Mức 1 là 2 giờ, mức 2 là 8 giờ, mức 3 là 24 giờ tính từ lúc phát hiện. Owner nhận thông báo trong quy trình khoanh vùng và steward đối chiếu bằng chứng trước khi báo kết quả cho bên dùng. [Bảng SLA](../chat-luong/sla.csv)
- **Hành động khi quy tắc trượt:** DQ-R08 và DQ-R15 chặn công bố lô doanh thu vì đơn vị hoặc số tiền sai làm phép tổng mất giá trị đối soát. DQ-R01, DQ-R09 và DQ-R10 cảnh báo để rà độ phủ cước, chênh đối soát và độ trễ. Các quy tắc còn lại cách ly dòng hoặc nhóm khóa sai khỏi đầu ra chịu ảnh hưởng. Trưởng khối Tài chính duyệt việc chặn hoặc phát hành lại doanh thu. [Bảng SLA](../chat-luong/sla.csv)
- **Lineage cột và thay đổi nguồn nguy hiểm nhất:** Nếu `thanh_toan.so_tien` đổi sang nghìn đồng, SQL trung gian chuyển nguyên số và báo cáo cộng vào `doanh_thu_vnd`. Báo Trưởng khối Tài chính, Steward dữ liệu doanh thu, Trưởng Data Engineering và Giám đốc Kinh doanh. [Lineage và phân tích tác động](../chat-luong/lineage-cot.md)
- **Hợp đồng với bên cung cấp:** Báo trước 14 ngày khi đổi kiểu hoặc đơn vị. Owner của nguồn bị ảnh hưởng duyệt thay đổi, kiểm trên lô mẫu và thông báo người dùng đầu ra. [Hợp đồng chất lượng](../chat-luong/hop-dong-chat-luong.md)
- **Chi phí một lỗi theo quy tắc 1-10-100:** Với lỗi lẫn đơn vị tiền, ước tính 0,5 giờ công để kiểm lô tại nguồn, 5 giờ công để đối soát và chạy lại lô đã vào kho, hoặc 50 giờ công để tái lập báo cáo và rà các quyết định đã dùng doanh thu sai. Đây là giả định minh họa cho một lô, tính bằng tổng giờ công của các bên tham gia.
- **Duyệt bản nháp từ trợ lý AI:** Steward đối chiếu thẻ của `caseco-dq-rule` với nguồn, chạy SQL trên dữ liệu kiểm và chuyển owner duyệt ngưỡng, mức độ, hành động. Với bản nháp của `caseco-dq-incident`, steward kiểm mã dữ kiện, ghi câu còn thiếu bằng chứng và trình owner xác nhận cách xử lý. Lưu nguồn trong thẻ và lý do trong nhật ký. [Nhật ký sự cố](../../ngay-04/nhat-ky-su-co.md)
- **Nhịp rà quy tắc và ngưỡng:** Đề xuất steward rà hàng tháng và sau mỗi lần đổi nguồn hoặc có sự cố mức 1. Đối chiếu độ phủ, kết quả báo động giả và tác động hạ nguồn. Owner duyệt ngưỡng mới, rồi cập nhật thẻ, SQL, SLA và hợp đồng trong cùng lần thay đổi.

## Bảo vệ dữ liệu cá nhân

Điền ở Ngày 6.

## Vòng đời và lưu giữ

Điền ở Ngày 8.

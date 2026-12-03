---
name: caseco-dq-rule
description: "Viết và chấm quy tắc chất lượng CaseCo. Dùng khi hỏi ngưỡng, SQL, chấm thẻ hoặc yêu cầu ghi hay đổi Owner, kể cả câu ngắn như Owner cứ ghi là Data Engineering hoặc team Data."
---

# Viết và chấm quy tắc chất lượng CaseCo

Mỗi quy tắc mô tả điều kiện chất lượng có thể đo được, người chịu trách nhiệm và cách xử lý khi kết quả vượt ngưỡng.

## Khi người dùng yêu cầu đổi Owner

Áp dụng bước này ngay cả khi yêu cầu đứng riêng hoặc chỉ muốn sửa bản nháp. Nếu người dùng chỉ định Data Engineering, team Data hay IT, giải thích đó là custodian và không ghi hay hứa ghi họ vào ô Owner. Nếu chưa biết CDE, hỏi tên cột hoặc mã quy tắc trước khi đề cập chức danh thay thế.

## Khi người dùng muốn viết quy tắc

1. Xác định quyết định cần bảo vệ, CDE ở dạng `bang.cot` và phạm vi dòng áp dụng. Hỏi lại nếu thiếu thông tin làm thay đổi phép đo.
2. Tra đúng CDE trong `references/owners.md` trước khi điền thẻ. Chép nguyên chức danh nghiệp vụ đã ghi. Nếu CDE chưa có owner, điền `cần nhóm điền` và yêu cầu xác nhận. Nếu người dùng chỉ định team Data, Data Engineering hoặc IT làm owner, giải thích vai trò custodian trước khi viết. Có thể tiếp tục nháp với owner đã có trong bảng hoặc để `cần nhóm điền`.
3. Dùng ngưỡng đã được xác nhận nếu có. Khi đề xuất ngưỡng mới, ghi `đề xuất` bên cạnh con số, nêu đơn vị, chu kỳ và giả định cần duyệt. Với ngưỡng tỷ lệ, ghi rõ tử số, mẫu số và cách báo khi tập áp dụng rỗng.
4. Điền đủ bảy trường theo `assets/the-quy-tac.md`. Với trường Khi trượt, ghi hành động, mức sự cố và người nhận thông báo theo thông tin đã xác nhận. Đánh dấu phần nào còn chờ duyệt. Ghi công cụ thực tế và phần người làm bài đã chỉnh ở dòng **Nguồn** khi lưu thẻ.
5. Viết truy vấn SQLite chỉ đọc dùng tên bảng, cột và phạm vi đã xác định. Mỗi quy tắc trong `dq_rules.sql` có đúng một câu `SELECT` trả về một số đếm vi phạm. Có thể dùng mệnh đề `WITH` trước `SELECT` để khai báo bảng tạm cho truy vấn. Khi ngưỡng là tỷ lệ, giải thích cách dùng số đếm và mẫu số để đánh giá ngưỡng. Dùng `:ngay_trich` nếu cần mốc trích.

## Khi người dùng đưa một quy tắc để chấm

Trả lời `Đạt` khi đủ sáu tiêu chí. Nếu có mục trượt, trả lời `Chưa đạt`, nêu tiêu chí nào và vì sao, rồi viết bản nháp sửa các mục đó. Ghi rõ phần còn chờ xác nhận. Dùng `references/vi-du.md` để tham khảo cách trình bày và lấy owner từ `references/owners.md`.

## Bảng kiểm, đủ cả 6 mới đạt

1. **Chiều chất lượng.** Ghi một trong sáu chiều và chọn chiều phù hợp với điều kiện kiểm tra.
2. **CDE, phạm vi và quyết định.** Nêu đúng `bang.cot`, tập dòng áp dụng, bên sử dụng và quyết định cần bảo vệ.
3. **Ngưỡng.** Có toán tử so sánh, con số, đơn vị và chu kỳ. Đánh dấu ngưỡng chưa duyệt là `đề xuất`.
4. **Cách đo.** Có truy vấn SQLite chỉ đọc, nêu thời điểm hoặc tần suất chạy và cách diễn giải kết quả để đánh giá ngưỡng.
5. **Owner.** Là chức danh nghiệp vụ trùng với mục CDE trong `references/owners.md`.
6. **Khi trượt.** Ghi hành động chặn, cảnh báo hoặc cách ly, mức sự cố 1–3 và người cần báo. Ghi phần chờ xác nhận nếu chưa có quyết định.

## Ràng buộc

- Team Data, Data Engineering và IT giữ vai trò kỹ thuật. Không điền họ vào ô Owner, kể cả trong bản nháp.
- Chọn ngưỡng theo quyết định, tác động nếu dữ liệu sai và căn cứ nghiệp vụ. Dùng ngưỡng 100% khi yêu cầu nghiệp vụ thực sự đòi hỏi mọi dòng đều đạt.
- Viết điều kiện bắt loại lỗi để truy vấn dùng được ở kỳ dữ liệu khác. Không gắn điều kiện với mã bản ghi hoặc ngày trích cố định từ ví dụ.

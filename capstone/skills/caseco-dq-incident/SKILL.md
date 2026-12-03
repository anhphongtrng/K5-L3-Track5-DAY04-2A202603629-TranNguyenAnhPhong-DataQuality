---
name: caseco-dq-incident
description: "Ghi sự cố chất lượng dữ liệu CaseCo. Dùng khi cần lập nhật ký sự cố, khoanh vùng ảnh hưởng hoặc tìm nguyên nhân gốc bằng 5 lần hỏi vì sao (5 Whys, root cause)."
---

# Nhật ký sự cố và nguyên nhân gốc CaseCo

## Các bước

1. Tóm tắt triệu chứng, thời điểm phát hiện, bảng hoặc cột liên quan và bên sử dụng bị ảnh hưởng. Đánh số dữ kiện `D1`, `D2` theo thứ tự và ghi nguồn của từng dữ kiện, chẳng hạn kết quả truy vấn, dòng CSV hoặc nhật ký xử lý. Ghi giả thuyết riêng.
2. Bắt đầu từ triệu chứng quan sát được. Hỏi tối đa 5 lần «vì sao», mỗi câu đi sâu vào câu trả lời trước và dẫn mã dữ kiện cho kết luận, ví dụ `(D2)`. Nếu thiếu căn cứ ở một bước, dừng chuỗi và ghi **Cần hỏi thêm** kèm câu hỏi, người cần hỏi và bằng chứng cần xem.
3. Khi đã có căn cứ, mô tả điều kiện trong quy trình, hệ thống hoặc vai trò cho phép vấn đề xảy ra hay lọt qua kiểm tra. Chọn một nhánh xương cá phù hợp trong sáu nhóm: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường. Nếu bằng chứng chưa đủ, ghi `Chưa xác nhận` cho cả nguyên nhân gốc và nhánh.
4. Nháp nhật ký theo `assets/nhat-ky-mau.md`. Ghi phạm vi ảnh hưởng gồm nguồn, kỳ dữ liệu và đầu ra liên quan, mức độ kèm lý do, owner nghiệp vụ, SLA và trạng thái thực tế. Ghi `chưa có quy tắc` nếu chưa xác định được quy tắc phát hiện.
5. Đề xuất một biện pháp sửa ở nguồn và một quy tắc phòng tái diễn, nêu cột, dấu hiệu cần bắt và cách đo. Nếu nguyên nhân còn là giả thuyết, ưu tiên khoanh vùng và thu thập bằng chứng trước khi chốt biện pháp sửa.

## Mức độ và SLA

Các mốc dưới đây là SLA đề xuất cho bài lab, tính từ lúc phát hiện. Trong thời hạn này, xác định nguồn, kỳ dữ liệu và đầu ra bị ảnh hưởng, báo owner và đề xuất biện pháp tạm thời. Nếu phạm vi còn thiếu dữ kiện, ghi mức tạm và nội dung cần xác nhận.

| Mức | Khi nào | SLA khoanh vùng |
|---|---|---|
| 1 | Ảnh hưởng nghiêm trọng hoặc có nguy cơ tức thời làm sai quyết định tài chính, thưởng tài xế hoặc số liệu sắp công bố. Cần xem xét dừng sử dụng đầu ra bị ảnh hưởng. | 2 giờ |
| 2 | Ảnh hưởng đáng kể nhưng giới hạn ở một kỳ, nguồn hoặc nhóm bản ghi. Có thể tiếp tục dùng phần dữ liệu đã được xác nhận an toàn. | 8 giờ |
| 3 | Ảnh hưởng nhỏ, chưa tác động đến quyết định đang diễn ra. Có thể theo dõi và lên lịch xử lý. | 24 giờ |

## Ràng buộc

- Tra owner nghiệp vụ của CDE trong `../caseco-dq-rule/references/owners.md`. Nếu thiếu mục hoặc không truy cập được tệp, điền `cần nhóm điền` và hỏi người phụ trách bài. Data Engineering và IT là đầu mối kỹ thuật, có thể hỗ trợ lấy log hoặc khoanh vùng.
- Nếu người dùng nói «nhân viên nhập sai», ghi đây là thông tin cần xác minh. Hỏi bước nhập nào cho phép giá trị sai đi qua, có kiểm tra đơn vị hoặc định dạng không, và log hay cấu hình nào xác nhận điều đó. Chỉ điền nguyên nhân gốc và nhánh khi có đủ bằng chứng.
- Để trạng thái `mới` hoặc `đang xử lý` khi nguyên nhân chưa xác nhận. Chỉ nháp trạng thái `đã đóng` khi có bằng chứng đã sửa ở nguồn, kiểm tra lại đạt và owner nghiệp vụ xác nhận.

# Quy tắc chất lượng cho CDE · anhphongtrng

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi `Nhóm` nếu nhóm tự viết. Nếu dùng AI, ghi tên công cụ thực tế và phần nhóm chỉnh, ví dụ `Codex, nhóm sửa cách đo`. Đây là thói quen minh bạch về đóng góp của AI, dùng lại ở Ngày 13.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

Các ngưỡng ghi «đề xuất», mức sự cố và hành động trong sáu thẻ là phương án cho bài lab, chờ owner nghiệp vụ duyệt. Các phép đo dưới đây là đặc tả để triển khai trong `dq_rules.sql` ở mốc Ngày 5.

### DQ-R01 · Độ phủ giá cước của chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · các dòng `hoan_thanh` theo ngày kết thúc chuyến, giờ Việt Nam. |
| Ngưỡng | Tỷ lệ thiếu ≤ 0,5% mỗi ngày, tương đương độ phủ ≥ 99,5% theo hợp đồng chuyến đi Ngày 3. |
| Đo bằng | Chạy lúc 06:00 cho ngày liền trước. Chia số dòng thiếu giá cước cho tổng số dòng hoàn thành của ngày rồi nhân 100. Tính `NULL`, chuỗi rỗng và chuỗi chỉ có khoảng trắng là thiếu. Giá cước bằng 0 được tính là đã điền. Mẫu số bằng 0 ghi `Không áp dụng`. Chuyến hoàn thành thiếu mốc kết thúc được kiểm ở DQ-R04. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành, Steward dữ liệu chuyến đi và đầu mối đối soát Tài chính. Cảnh báo ngày có độ phủ thấp để đối soát với nguồn tính cước trước khi chốt báo cáo giá cước. |
| Phục vụ quyết định | Vận hành và Tài chính quyết định báo cáo giá cước chuyến hoàn thành trong ngày đã đủ dữ liệu để đối soát hay cần bổ sung. |

**Nguồn:** Codex, dùng skill `caseco-dq-rule` và đối chiếu ngưỡng trong hợp đồng Ngày 3. · **Hành động khi trượt:** cảnh báo

### DQ-R02 · Giá cước đã điền không âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · mọi dòng có giá cước trong lô chuyến đi, đơn vị VND. |
| Ngưỡng | 0 dòng có giá cước âm mỗi lô, theo hợp đồng chuyến đi Ngày 3. Giá cước bằng 0 nằm trong miền cho phép. |
| Đo bằng | Chạy sau khi nạp lô 06:00 và trước bước tổng hợp. Trong các giá trị số đã điền, đếm dòng có `gia_cuoc_vnd < 0`. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi. Cách ly dòng vi phạm khỏi các phép tổng hợp giá cước và đối chiếu dấu số với hệ thống nguồn. |
| Phục vụ quyết định | Vận hành quyết định dòng giá cước nào đủ điều kiện đưa vào báo cáo giá cước. Nhóm Khoa học dữ liệu dùng kết quả để kiểm tra đầu vào tính giá cước trung bình theo tài xế. |

**Nguồn:** Codex, dùng skill `caseco-dq-rule` và đối chiếu miền giá cước trong hợp đồng Ngày 3. · **Hành động khi trượt:** cách ly

### DQ-R03 · Trạng thái thuộc danh mục cho phép

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.trang_thai` · mọi dòng trong lô chuyến đi. |
| Ngưỡng | Đề xuất 0 dòng sai mã trạng thái mỗi lô. Hai mã cho phép là `hoan_thanh` và `huy`. |
| Đo bằng | Chạy sau khi nạp lô 06:00, trước bước lọc chuyến hoàn thành. Đếm dòng có `trang_thai` là `NULL` hoặc giá trị gốc khác cả hai mã cho phép. Giá trị rỗng, sai kiểu chữ hoặc có khoảng trắng thừa đều vi phạm phép so sánh chính xác. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành, Steward dữ liệu chuyến đi và Trưởng Data Engineering. Cách ly dòng sai mã, xác minh giá trị tại nguồn rồi chạy lại phép kiểm. |
| Phục vụ quyết định | Vận hành quyết định bản ghi nào đủ điều kiện phân nhóm chuyến hoàn thành hoặc chuyến hủy trước khi tổng hợp. |

**Nguồn:** Codex, dùng skill `caseco-dq-rule` và danh mục trạng thái trong hợp đồng Ngày 3. · **Hành động khi trượt:** cách ly

### DQ-R04 · Chuyến hoàn thành có mốc kết thúc tương ứng

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · đối chiếu dòng `hoan_thanh` với `ket_thuc_luc` của cùng bản ghi. |
| Ngưỡng | Đề xuất 0 chuyến hoàn thành thiếu mốc kết thúc mỗi lô. |
| Đo bằng | Chạy sau khi nạp lô 06:00, trước bước nhóm doanh thu theo ngày kết thúc. Đếm dòng có `trang_thai = 'hoan_thanh'` và `ket_thuc_luc` là `NULL`, rỗng hoặc chỉ gồm khoảng trắng. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành và Steward dữ liệu chuyến đi. Cách ly chuyến khỏi báo cáo theo ngày và đối chiếu sự kiện kết thúc ở ứng dụng nguồn. |
| Phục vụ quyết định | Vận hành xác định chuyến hoàn thành thuộc ngày báo cáo nào để chốt số chuyến và hỗ trợ đối soát doanh thu theo ngày. |

**Nguồn:** Codex, dùng skill `caseco-dq-rule` và giới hạn phép kiểm theo chiều từ trạng thái hoàn thành đến mốc kết thúc. · **Hành động khi trượt:** cách ly

### DQ-R05 · Chuyến hoàn thành có mã tài xế

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · các dòng có `trang_thai = 'hoan_thanh'`. Chuyến hủy trước khi có tài xế nhận có thể thiếu mã theo hợp đồng Ngày 3. |
| Ngưỡng | Đề xuất 0 chuyến hoàn thành thiếu mã tài xế mỗi lô. |
| Đo bằng | Chạy sau khi nạp lô 06:00 và trước khi tính đặc trưng tài xế. Đếm dòng hoàn thành có `tai_xe_id` là `NULL`, rỗng hoặc chỉ gồm khoảng trắng. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành, Steward dữ liệu chuyến đi và nhóm Khoa học dữ liệu. Cách ly dòng vi phạm khỏi bảng đặc trưng tài xế và đối chiếu lịch sử phân công chuyến. |
| Phục vụ quyết định | Vận hành xác định chuyến hoàn thành nào có thể ghi nhận cho tài xế khi tổng hợp chuyến và tính thưởng. |

**Nguồn:** Codex, dùng skill `caseco-dq-rule` và đối chiếu ngoại lệ của chuyến hủy trong hợp đồng Ngày 3. · **Hành động khi trượt:** cách ly

### DQ-R06 · Mã tài xế đúng mẫu TX và bốn chữ số

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.tai_xe_id` · mọi dòng có mã tài xế trong lô chuyến đi. |
| Ngưỡng | Đề xuất 0 dòng sai định dạng mã tài xế mỗi lô. |
| Đo bằng | Chạy sau khi nạp lô 06:00, trước khi nhóm dữ liệu theo tài xế. Bỏ qua ô thiếu mã trong phép kiểm định dạng. Đếm các dòng có giá trị gốc không khớp chính xác `TX[0-9][0-9][0-9][0-9]` theo phép `GLOB`. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành, Steward dữ liệu chuyến đi và nhóm Khoa học dữ liệu. Cách ly dòng có mã sai mẫu và đối chiếu với danh mục tài xế trước khi dùng lại. |
| Phục vụ quyết định | Nhóm Khoa học dữ liệu xác định mã nào có thể dùng để nhóm chuyến theo tài xế trước khi tính đặc trưng phục vụ chấm điểm. |

**Nguồn:** Codex, dùng skill `caseco-dq-rule` và mẫu mã trong skill hồ sơ CaseCo. · **Hành động khi trượt:** cách ly

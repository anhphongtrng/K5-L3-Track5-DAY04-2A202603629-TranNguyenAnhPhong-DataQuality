# Quy tắc chất lượng cho CDE · anhphongtrng

> **Cuối buổi (phần capstone 2:25–2:45):** dùng skill `caseco-dq-rule` nháp ít nhất hai quy tắc cho mỗi CDE
> `chuyen_di.gia_cuoc_vnd`, `chuyen_di.trang_thai`, `chuyen_di.tai_xe_id`. Nhóm quyết ngưỡng và owner.
> Dòng **Nguồn:** ghi tác giả hoặc công cụ đã dùng, kèm phần người làm bài đã chỉnh nếu có.
>
> **Trước buổi Ngày 5:** thêm thẻ tới ít nhất 12 quy tắc (DQ-R07 trở đi), phủ đủ sáu chiều, có `chuyen_di.kenh`
> và `thanh_toan.so_tien`/`thanh_toan.don_vi`, ít nhất một quy tắc đối chiếu hai bảng. Mỗi thẻ có
> **Hành động khi trượt:** `chặn`, `cảnh báo` hoặc `cách ly`, và một câu SQL cùng mã trong `dq_rules.sql`.
>
> Owner phải trùng `capstone/skills/caseco-dq-rule/references/owners.md`. Ngưỡng là con số.
> "Khi trượt" ghi "Mở sự cố mức 1/2/3, báo <ai>". Cách viết theo `capstone/skills/caseco-dq-rule/assets/the-quy-tac.md`.

Các ngưỡng ghi «đề xuất», mức sự cố và hành động là phương án cho bài lab, chờ owner nghiệp vụ duyệt. Truy vấn cùng mã nằm trong [dq_rules.sql](dq_rules.sql). Mỗi truy vấn trả về số dòng vi phạm và được chạy sau khi nạp lô dữ liệu.

### DQ-R01 · Độ phủ giá cước của chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Đầy đủ |
| CDE và phạm vi | `chuyen_di.gia_cuoc_vnd` · các dòng `hoan_thanh` có ngày kết thúc đã khép trong lô, theo giờ Việt Nam. |
| Ngưỡng | Tỷ lệ thiếu ≤ 0,5% mỗi ngày, tương đương độ phủ ≥ 99,5% theo hợp đồng chuyến đi Ngày 3. |
| Đo bằng | Chạy lúc 06:00 trên các ngày kết thúc trước ngày của `:ngay_trich`. Tính tỷ lệ số dòng thiếu giá cước trên tổng số dòng hoàn thành của từng ngày. Tính `NULL`, chuỗi rỗng và chuỗi trắng là thiếu. Cước 0 được tính là đã điền. SQL cộng số dòng thiếu của những ngày vượt ngưỡng. Ngày không có chuyến trong phạm vi được bỏ qua. DQ-R04 rà những chuyến không có mốc kết thúc sử dụng được. |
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

### DQ-R04 · Chuyến hoàn thành có mốc kết thúc đọc được

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.trang_thai` · đối chiếu dòng `hoan_thanh` với `ket_thuc_luc` của cùng bản ghi. |
| Ngưỡng | Đề xuất 0 chuyến hoàn thành thiếu mốc kết thúc sử dụng được mỗi lô. |
| Đo bằng | Chạy sau khi nạp lô 06:00, trước bước nhóm doanh thu theo ngày kết thúc. Đếm dòng `hoan_thanh` có `DATETIME(ket_thuc_luc)` trả về `NULL`, gồm mốc trống hoặc không đọc được. Quy tắc vẫn cần chạy khi lô thử không có dòng vi phạm vì đầu ra ngày phụ thuộc mốc đó. |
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

### DQ-R07 · Mã kênh thuộc danh mục CaseCo

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `chuyen_di.kenh` · mọi dòng trong lô chuyến đi. |
| Ngưỡng | 0 dòng sai mã kênh mỗi lô, theo danh mục trong hợp đồng Ngày 3. |
| Đo bằng | Kiểm trước bước tổng hợp doanh thu. Đếm ô `NULL` hoặc giá trị khác `ung_dung`, `doi_tac`, `doanh_nghiep`, so đúng mã gốc. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành, Steward dữ liệu chuyến đi và Trưởng Marketing. Cách ly dòng sai mã để doanh thu được rà lại theo đúng kênh. |
| Phục vụ quyết định | Marketing và Kinh doanh quyết định phân bổ ngân sách theo kênh từ số liệu đã đối soát. |

**Nguồn:** Codex, đối chiếu danh mục kênh của hợp đồng chuyến đi Ngày 3. · **Hành động khi trượt:** cách ly

### DQ-R08 · Đơn vị khoản thu thành công là VND

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.don_vi` · mọi khoản thu `thanh_cong` đi vào lô báo cáo doanh thu. |
| Ngưỡng | 0 khoản thu có đơn vị khác VND hoặc thiếu đơn vị mỗi lô. |
| Đo bằng | Kiểm trước phép tổng `so_tien`. Đếm các khoản `thanh_cong` có `don_vi IS NULL` hoặc mã đơn vị khác `VND`. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính, Steward dữ liệu doanh thu, Trưởng Data Engineering và Giám đốc Kinh doanh. Chặn công bố lô doanh thu bị ảnh hưởng và đối soát hợp đồng giao diện thanh toán. |
| Phục vụ quyết định | Tài chính quyết định có thể phát hành doanh thu theo kênh với đơn vị đồng nhất hay không. |

**Nguồn:** Codex, dựa trên sự cố DQ-1 và đặc tả đơn vị của bài. · **Hành động khi trượt:** chặn

### DQ-R09 · Khoản thu đơn khớp giá cước kỳ vọng

| Trường | Giá trị |
|---|---|
| Chiều | Chính xác |
| CDE và phạm vi | `thanh_toan.so_tien` · một khoản thu `thanh_cong` bằng VND ghép với đúng một dòng chuyến `hoan_thanh` theo `chuyen_id`. Cả hai số tiền phải là số nguyên không âm. Giá cước sau ưu đãi là mốc kỳ vọng khi hai hệ thống ghi nhận cùng phạm vi thu. |
| Ngưỡng | Đề xuất chênh lệch tuyệt đối ≤ 1.000 VND trên mỗi cặp đủ điều kiện trong lô. |
| Đo bằng | Đối soát sau khi nạp. Lấy khóa chuyến xuất hiện đúng một lần trong `chuyen_di` và có đúng một thanh toán thành công, rồi đếm số cặp có độ lệch giữa `so_tien` và `gia_cuoc_vnd` lớn hơn 1.000 VND. Khoản bằng 0 khớp giá cước 0. Chuyến có nhiều khoản thu cần đối soát riêng. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính, Steward dữ liệu doanh thu và Steward dữ liệu chuyến đi. Cảnh báo để kiểm chứng từ, phí phụ và khoản điều chỉnh trước khi kết luận sai số tiền nguồn. |
| Phục vụ quyết định | Tài chính chọn các khoản cần rà lại trước khi xác nhận doanh thu đã khớp với phí phải thu. |

**Nguồn:** Codex, đối chiếu phạm vi giá cước trong hợp đồng Ngày 3 và ngưỡng tham chiếu của script Lab 4. · **Hành động khi trượt:** cảnh báo

### DQ-R10 · Chuyến hoàn thành được ghi nhận đúng hạn

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ghi_nhan_luc` · các chuyến `hoan_thanh` có mốc kết thúc và ghi nhận đọc được. |
| Ngưỡng | Đề xuất độ trễ ≤ 2 giờ mỗi chuyến trong lô. |
| Đo bằng | Kiểm sau khi nạp. Đếm dòng có `ghi_nhan_luc` muộn hơn `ket_thuc_luc` cộng 2 giờ. Dùng cùng giờ Việt Nam cho cả hai trường. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 3, báo Trưởng khối Vận hành, Steward dữ liệu chuyến đi và Trưởng Data Engineering. Cảnh báo về bản ghi đến muộn để rà lại các ngày đã chốt. |
| Phục vụ quyết định | Vận hành xác định kỳ báo cáo cần cập nhật sau khi dữ liệu đến bổ sung. |

**Nguồn:** Codex, dùng mốc tham chiếu 2 giờ của `profile.py` trong Lab 4. · **Hành động khi trượt:** cảnh báo

### DQ-R11 · Khóa chuyến duy nhất trong lô

| Trường | Giá trị |
|---|---|
| Chiều | Duy nhất |
| CDE và phạm vi | `chuyen_di.chuyen_id` · khóa đã điền trong lô chuyến đi. |
| Ngưỡng | 0 bản ghi thừa do trùng khóa mỗi lô, theo hợp đồng chuyến đi Ngày 3. |
| Đo bằng | Kiểm trước khi đếm chuyến hoặc ghép thanh toán. Gom nhóm theo mã gốc và cộng số dòng thừa của từng nhóm. Mã có `n` dòng đóng góp `n - 1` vi phạm. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành, Steward dữ liệu chuyến đi và Steward dữ liệu doanh thu. Cách ly nhóm khóa trùng để xác minh bản ghi chính thức tại nguồn. |
| Phục vụ quyết định | Vận hành và Tài chính kiểm tra số chuyến và số tiền trước khi tổng hợp, tránh nhân bản trong phép ghép. |

**Nguồn:** Codex, dựa trên định nghĩa khóa chuyến trong hợp đồng Ngày 3. · **Hành động khi trượt:** cách ly

### DQ-R12 · Giờ kết thúc chuyến nằm trong kỳ trích

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · các dòng có mốc kết thúc đọc được trong lô. |
| Ngưỡng | Đề xuất 0 mốc kết thúc sau thời điểm trích mỗi lô. |
| Đo bằng | Kiểm ngay sau khi nạp. Chuẩn hóa hai mốc thời gian bằng `DATETIME()` và đếm dòng có `ket_thuc_luc` lớn hơn `:ngay_trich`. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành, Steward dữ liệu chuyến đi và nhóm Khoa học dữ liệu. Cách ly dòng sai kỳ trước khi nhóm ngày hoặc tính thời điểm chuyến gần nhất. |
| Phục vụ quyết định | Vận hành bảo vệ số chuyến theo kỳ. Nhóm Khoa học dữ liệu bảo vệ đặc trưng chuyến cuối cùng của tài xế. |

**Nguồn:** Codex, áp dụng mốc trích tham số theo Handout 10. · **Hành động khi trượt:** cách ly

### DQ-R13 · Giờ thanh toán nằm trong kỳ trích

| Trường | Giá trị |
|---|---|
| Chiều | Kịp thời |
| CDE và phạm vi | `thanh_toan.thoi_diem` · mọi dòng thanh toán có thời điểm đọc được trong lô. |
| Ngưỡng | Đề xuất 0 thời điểm thanh toán sau thời điểm trích mỗi lô. |
| Đo bằng | Kiểm sau khi nạp. Đếm dòng có `DATETIME(thoi_diem)` lớn hơn `DATETIME(:ngay_trich)` trước khi đưa thanh toán vào đối soát. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Tài chính và Steward dữ liệu doanh thu. Cách ly dòng có thời điểm sau kỳ trích và xác minh kỳ hạch toán tại nguồn. |
| Phục vụ quyết định | Tài chính xác định giao dịch đủ điều kiện đối soát tại thời điểm chốt. |

**Nguồn:** Codex, áp dụng quy ước kiểm thời điểm trích của Handout 10. · **Hành động khi trượt:** cách ly

### DQ-R14 · Thứ tự thời gian hợp lý ở chuyến hoàn thành

| Trường | Giá trị |
|---|---|
| Chiều | Nhất quán |
| CDE và phạm vi | `chuyen_di.ket_thuc_luc` · đối chiếu với `dat_luc` và `ghi_nhan_luc` trên chuyến `hoan_thanh`. |
| Ngưỡng | Đề xuất 0 chuyến vi phạm thứ tự thời gian mỗi lô. |
| Đo bằng | Kiểm trước khi dùng thời điểm kết thúc để tính đặc trưng hoặc tổng hợp theo ngày. Đếm mỗi dòng một lần nếu kết thúc trước lúc đặt hoặc kết thúc sau lúc ghi nhận. Mỗi phép so dùng các mốc đọc được. |
| Owner | Trưởng khối Vận hành |
| Khi trượt | Mở sự cố mức 2, báo Trưởng khối Vận hành, Steward dữ liệu chuyến đi và nhóm Khoa học dữ liệu. Cách ly dòng thời gian mâu thuẫn để đối chiếu log sự kiện ứng dụng. |
| Phục vụ quyết định | Vận hành và nhóm Khoa học dữ liệu xác định các chuyến có thể dùng để tính kỳ báo cáo và đặc trưng thời gian. |

**Nguồn:** Codex, dựa trên thứ tự các sự kiện chuyến đi trong hợp đồng Ngày 3 và bài hồ sơ. · **Hành động khi trượt:** cách ly

### DQ-R15 · Khoản thu thành công có số tiền nguyên không âm

| Trường | Giá trị |
|---|---|
| Chiều | Hợp lệ |
| CDE và phạm vi | `thanh_toan.so_tien` · mọi giao dịch thu có trạng thái `thanh_cong`. |
| Ngưỡng | Đề xuất 0 khoản thu thành công thiếu số tiền, sai kiểu số nguyên hoặc mang số âm mỗi lô. |
| Đo bằng | Kiểm trước bước tổng doanh thu. Đếm giao dịch có `TYPEOF(so_tien)` khác `integer`, gồm `NULL`, hoặc số tiền nhỏ hơn 0. Khoản thu 0 vẫn hợp lệ về kiểu và miền giá trị. Phép kiểm bảo vệ phép tổng ngay cả ở lô không có vi phạm, vì số tiền thiếu hoặc sai kiểu có thể bị bỏ qua hay ép kiểu khi cộng. |
| Owner | Trưởng khối Tài chính |
| Khi trượt | Mở sự cố mức 1, báo Trưởng khối Tài chính, Steward dữ liệu doanh thu, Trưởng Data Engineering và Giám đốc Kinh doanh. Chặn công bố lô doanh thu bị ảnh hưởng và kiểm tra giao dịch nguồn. |
| Phục vụ quyết định | Tài chính xác định lô có đủ số tiền sử dụng được để phát hành doanh thu hay chưa. |

**Nguồn:** Codex, dựa trên kiểu `INTEGER` của bộ nạp lab và phạm vi khoản thu thành công của pipeline. · **Hành động khi trượt:** chặn

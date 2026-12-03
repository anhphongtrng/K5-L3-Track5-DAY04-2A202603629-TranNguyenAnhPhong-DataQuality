# Nhật ký sự cố chất lượng dữ liệu · anhphongtrng

> Mỗi sự cố một mục, đánh mã lần lượt từ DQ-1. Lab 4 cần ít nhất một mục cho lỗi nặng nhất của tuần 48.
> Skill 3 nháp, nhóm duyệt. Mỗi lần "vì sao" dẫn một dữ kiện trong danh sách, ví dụ "(D2)". Thiếu dữ kiện thì dừng và ghi **Cần hỏi thêm:**, không bịa.
> Nhánh xương cá chọn một trong: con người, quy trình, hệ thống, dữ liệu đầu vào, đo lường, môi trường.
> Owner là chức danh nghiệp vụ trong `references/owners.md`, không phải Data Engineering hay IT.
> Tiêu đề mỗi mục gồm mã và tên ngắn của sự cố.

### DQ-1 · Tổng hợp doanh thu dùng lẫn đơn vị tiền thanh toán

| Trường | Giá trị |
|---|---|
| Quy tắc trượt | Phép kiểm `thanh_toan.don_vi = VND` trong `profile.py`. Chưa có mã quy tắc riêng. |
| Phát hiện lúc, bởi | Ngày 03/12/2026, trong hai lượt có script của Lab 4 (`L2a`, `L2b`). Dữ liệu được trích ngày 30/11/2026 lúc 06:00. |
| Mức độ | 2, tạm thời. Đã tái lập sai lệch trên báo cáo doanh thu theo kênh cho giao dịch minh họa. Cần xác định phạm vi và việc sử dụng của báo cáo để chốt mức. |
| Owner | Trưởng khối Tài chính |
| SLA | Khoanh vùng trong 8 giờ từ lúc phát hiện, theo mức 2 đề xuất trong skill sự cố. |
| Ảnh hưởng | Bảng `doanh_thu_theo_kenh` và người dùng báo cáo kinh doanh. Riêng giao dịch minh họa đóng góp 160 vào cột `doanh_thu_vnd` trong khi số tiền quy đổi là 160.000 VND, chênh 159.840 VND. |
| Trạng thái | Mới |

**Dữ kiện:** Phát hiện trong lượt chạy script, sau đó đối chiếu CSV và SQL.

- **D1.** Dòng dữ liệu 10 của `thanh_toan_tuan48.csv` là `TT480010`, thanh toán thành công cho chuyến `CX48011`, với `so_tien = 160` và `don_vi = nghin_VND`. CSV chuyến đi ghi chuyến đã hoàn thành ở kênh `doi_tac` ngày 23/11/2026, giá cước 160.000 VND.
- **D2.** `02_stg_thanh_toan.sql` giữ các thanh toán thành công và chuyển nguyên `so_tien`, `don_vi` sang bảng trung gian.
- **D3.** `03_doanh_thu_theo_kenh.sql` ghép hai bảng theo `chuyen_id`, cộng trực tiếp `so_tien` vào `doanh_thu_vnd` và không quy đổi theo `don_vi`.
- **D4.** `profile.py` báo dòng 10 vi phạm miền đơn vị VND ở cả hai lượt. Chưa có log xuất dữ liệu hoặc hợp đồng giao diện của hệ thống thanh toán để xác nhận nguyên nhân ở nguồn.

**5 lần vì sao**

1. Vì sao giao dịch này làm doanh thu kênh bị tính thiếu? Khoản 160 nghìn VND được cộng dưới dạng 160 VND (D1, D3).
2. Vì sao giá trị 160 được cộng thẳng? Phép tổng hợp dùng `SUM(t.so_tien)` và đặt tên kết quả theo VND (D3).
3. Vì sao phép tổng hợp nhận được dòng này? Thanh toán đã thành công và khóa `chuyen_id` khớp với chuyến hoàn thành (D1, D2, D3).
4. Vì sao đến bước tổng hợp mà số tiền vẫn ở đơn vị nghìn VND? Bước trung gian giữ cặp số tiền và đơn vị gốc, còn bước tổng hợp chưa có phép quy đổi hay điều kiện chặn theo đơn vị (D2, D3).
5. Vì sao hệ thống nguồn xuất đơn vị nghìn VND? Dừng ở đây vì chưa có hợp đồng giao diện, cấu hình xuất và log giao dịch nguồn (D4).

**Nguyên nhân gốc:** Đã xác nhận lỗi ở bước tổng hợp vì cộng trực tiếp các số tiền khác đơn vị. Nguyên nhân phát sinh đơn vị ở hệ thống thanh toán còn chờ xác minh.

**Nhánh xương cá:** Hệ thống, đối với lỗi tổng hợp đã xác nhận.

**Sửa ở nguồn:** Sau khi owner và đầu mối thanh toán xác nhận đơn vị đích trong hợp đồng, chuẩn hóa đồng thời `so_tien` và `don_vi` ở bước xuất dữ liệu thanh toán. Chạy lại các kỳ bị ảnh hưởng và đối soát doanh thu sau sửa.

**Quy tắc mới:** Đề xuất kiểm trước bước tổng hợp. Đếm giao dịch `thanh_cong` có `don_vi` trống hoặc khác `VND`. Ngưỡng đề xuất là 0 giao dịch vi phạm mỗi lô. Nếu trượt, đề xuất chặn phát hành báo cáo bị ảnh hưởng và báo owner.

**Cần hỏi thêm:** Hỏi đầu mối hệ thống thanh toán về hợp đồng, log của giao dịch `TT480010` và cấu hình xuất tại mốc trích. Nhờ Data Engineering khoanh vùng các kỳ dùng chung luồng xuất và hỏi Trưởng khối Tài chính về các báo cáo đã sử dụng số liệu.

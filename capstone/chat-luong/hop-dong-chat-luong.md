# Hợp đồng chất lượng dữ liệu · nguồn chuyến đi và thanh toán · anhphongtrng

> Mốc: trước buổi Ngày 5. Hợp đồng là cam kết giữa bên sinh dữ liệu (ứng dụng, hệ thống thanh toán) và bên dùng
> (Data Engineering, báo cáo doanh thu, mô hình tài xế). Mỗi cột ghi kiểu, đơn vị hoặc định dạng, miền giá trị hợp lệ,
> mã quy tắc trong `quy-tac-cde.md` kiểm cột đó, và chiều theo chuẩn ODCS (Open Data Contract Standard):
> `accuracy`, `completeness`, `conformity`, `consistency`, `coverage`, `timeliness`, `uniqueness` (có thể ghi nhiều, cách nhau dấu phẩy).

Bản dự thảo cho CaseCo, dùng để thống nhất cách kiểm giữa hai bên cung cấp và các bên dùng dữ liệu.

**Bên cung cấp:** Đội ứng dụng đặt xe cung cấp `chuyen_di`. Đầu mối hệ thống thanh toán cung cấp `thanh_toan`.

**Bên sử dụng:** Data Engineering vận hành pipeline. Tài chính và Kinh doanh dùng báo cáo doanh thu. Nhóm Khoa học dữ liệu dùng dữ liệu chuyến đi để tính đặc trưng tài xế.

**Owner hợp đồng (chức danh):** Trưởng khối Vận hành duyệt phần chuyến đi. Trưởng khối Tài chính duyệt phần thanh toán và đầu ra doanh thu.

| Cột | Kiểu | Đơn vị hoặc định dạng | Miền giá trị hợp lệ | Quy tắc (mã) | Chiều ODCS |
|---|---|---|---|---|---|
| chuyen_di.gia_cuoc_vnd | INTEGER | Đồng Việt Nam, số nguyên sau ưu đãi | Cước đã điền ≥ 0. Có giá cước ở ít nhất 99,5% dòng hoàn thành của mỗi ngày đã khép. Cước 0 là giá trị đã điền. | DQ-R01, DQ-R02 | completeness, conformity |
| chuyen_di.trang_thai | TEXT | Mã có phân biệt chữ hoa, chữ thường | Một trong `hoan_thanh`, `huy`. Chuyến hoàn thành phải có mốc kết thúc sử dụng được. | DQ-R03, DQ-R04 | conformity, consistency |
| chuyen_di.tai_xe_id | TEXT | `TX` viết hoa theo sau bởi đúng bốn chữ số ASCII | Bắt buộc khi hoàn thành. Chuyến hủy trước lúc có tài xế có thể để trống. Mã đã điền phải khớp định dạng. | DQ-R05, DQ-R06 | completeness, conformity |
| chuyen_di.kenh | TEXT | Mã kênh theo danh mục | Bắt buộc và thuộc `ung_dung`, `doi_tac`, `doanh_nghiep`. | DQ-R07 | conformity |
| thanh_toan.so_tien | INTEGER | Đồng Việt Nam, đơn vị khai báo ở `don_vi` | Khoản thu thành công có giá trị nguyên ≥ 0. Với cặp một chuyến, một khoản thu đủ điều kiện đối soát, đề xuất chênh giá cước ≤ 1.000 VND. | DQ-R09, DQ-R15 | accuracy, conformity |
| thanh_toan.don_vi | TEXT | Mã đơn vị tiền viết hoa | Khoản thu thành công phải có giá trị `VND`. | DQ-R08 | conformity |

## Thay đổi và vi phạm

**Số ngày báo trước khi đổi kiểu hoặc đơn vị:** 14

Bên cung cấp gửi thông báo cho hai owner và các đầu mối sử dụng, kèm ngày áp dụng, schema hoặc đơn vị mới và dữ liệu mẫu để chạy đối soát. Mốc 14 ngày lấy từ hợp đồng chuyến đi Ngày 3 và được đề xuất áp dụng cùng cho thanh toán.

**Khi bên cung cấp vi phạm hợp đồng, ai quyết định chặn pipeline:** Trưởng khối Tài chính quyết định chặn hoặc phát hành lại báo cáo doanh thu khi DQ-R08 hay DQ-R15 trượt. Trưởng khối Vận hành quyết định khôi phục sử dụng dữ liệu chuyến đi sau khi khoanh vùng vi phạm thuộc nguồn này. Data Engineering thực thi hành động được owner duyệt.

**dbt contract có bắt được đổi đơn vị không:** Kiểm tra schema của dbt vẫn có thể đạt nếu `so_tien` đổi cách tính từ đồng sang nghìn đồng mà vẫn là `INTEGER`. DQ-R08 phát hiện sai mã đơn vị. Nếu nhà cung cấp đổi trị số và giữ mã `VND`, DQ-R09 hỗ trợ phát hiện bằng đối soát cước và khoản thu trên các cặp đủ điều kiện. [Tài liệu dbt model contracts](https://docs.getdbt.com/docs/mesh/govern/model-contracts)

Tên chiều chất lượng trong bảng theo [ODCS Data Quality](https://bitol-io.github.io/open-data-contract-standard/latest/data-quality/).

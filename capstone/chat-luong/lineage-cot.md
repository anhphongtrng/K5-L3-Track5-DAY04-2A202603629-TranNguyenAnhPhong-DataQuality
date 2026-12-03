# Lineage cấp cột · pipeline doanh thu và đặc trưng tài xế · anhphongtrng

Mỗi dòng mô tả ảnh hưởng từ cột nguồn sang cột đích trong SQL hiện tại. `DIRECT` là quan hệ tạo giá trị. `INDIRECT` thể hiện ảnh hưởng qua lọc, ghép, nhóm hoặc điều kiện. [Quy ước OpenLineage](https://openlineage.io/docs/spec/facets/dataset-facets/column_lineage_facet/#transformation-type)

| Cột đích | Cột nguồn | Loại | Kiểu con | Bước SQL |
|---|---|---|---|---|
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.gia_cuoc_vnd | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.chuyen_id | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.chuyen_id | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_chuyen_di.kenh | chuyen_di.kenh | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.ket_thuc_luc | DIRECT | IDENTITY | 01_stg_chuyen_di.sql |
| stg_chuyen_di.ket_thuc_luc | chuyen_di.trang_thai | INDIRECT | FILTER | 01_stg_chuyen_di.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.chuyen_id | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.chuyen_id | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.so_tien | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| stg_thanh_toan.so_tien | thanh_toan.trang_thai | INDIRECT | FILTER | 02_stg_thanh_toan.sql |
| stg_thanh_toan.don_vi | thanh_toan.don_vi | DIRECT | IDENTITY | 02_stg_thanh_toan.sql |
| doanh_thu_theo_kenh.ngay | stg_chuyen_di.ket_thuc_luc | DIRECT | TRANSFORMATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.kenh | stg_chuyen_di.kenh | DIRECT | IDENTITY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.so_tien | DIRECT | AGGREGATION | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.doanh_thu_vnd | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_thanh_toan.chuyen_id | INDIRECT | JOIN | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.ket_thuc_luc | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| doanh_thu_theo_kenh.so_chuyen | stg_chuyen_di.kenh | INDIRECT | GROUP_BY | 03_doanh_thu_theo_kenh.sql |
| dac_trung_tai_xe.tai_xe_id | chuyen_di.tai_xe_id | DIRECT | IDENTITY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.so_chuyen_dat | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.ty_le_huy | chuyen_di.tai_xe_id | INDIRECT | GROUP_BY | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.gia_cuoc_vnd | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.trang_thai | INDIRECT | CONDITIONAL | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.gia_tb_vnd | chuyen_di.tai_xe_id | INDIRECT | FILTER | 04_dac_trung_tai_xe.sql |
| dac_trung_tai_xe.chuyen_cuoi_luc | chuyen_di.ket_thuc_luc | DIRECT | AGGREGATION | 04_dac_trung_tai_xe.sql |

## Phân tích tác động

**Thay đổi:** Một phần khoản thu thành công được xuất theo nghìn đồng thay vì đồng, trong khi `so_tien` vẫn là số nguyên. Tình huống đã được ghi trong [DQ-1](../../ngay-04/nhat-ky-su-co.md).

**Cột hạ nguồn bị ảnh hưởng:** `thanh_toan.so_tien` → `stg_thanh_toan.so_tien` → `doanh_thu_theo_kenh.doanh_thu_vnd`. Giá trị `don_vi` được chép sang bảng trung gian, còn bước 03 chỉ cộng số tiền gốc.

**Báo cho:** Trưởng khối Tài chính, Steward dữ liệu doanh thu, Trưởng Data Engineering và Giám đốc Kinh doanh.

**Chặn, cảnh báo hay cách ly:** Chặn công bố lô doanh thu bị ảnh hưởng khi DQ-R08 có vi phạm. Theo SLA mức 1, khoanh vùng trong 2 giờ kể từ lúc phát hiện.

**Vì sao:** Cộng các trị số ở hai đơn vị làm sai doanh thu theo ngày và kênh. Báo cáo kỳ đó chỉ phát hành sau khi xác minh đơn vị từ nguồn và đối soát bản trích đã sửa.

## Chất lượng cho mô hình

**Đặc trưng nào bị lỗi tuần 48 làm sai, và sai theo hướng nào:** Chuyến hoàn thành thiếu `tai_xe_id` bị lọc ở bước 04, làm `so_chuyen_dat` của tài xế thực bị đếm thiếu. Mã tài xế sai mẫu có thể chia lịch sử của cùng người sang nhóm khác nếu đối chiếu danh mục xác nhận hai mã cùng chỉ một tài xế. Giá cước hoàn thành âm được đưa vào `AVG` sẽ kéo `gia_tb_vnd` xuống.

**Lệch giữa lúc huấn luyện và lúc chạy:** Bước 04 đọc trực tiếp `chuyen_di`. Nếu dữ liệu huấn luyện đã chuẩn hóa trạng thái nhưng lượt chấm điểm vẫn dùng mã gốc, `CASE` có thể loại chuyến hoàn thành khỏi `gia_tb_vnd` hoặc tính một chuyến hủy vào nhóm không hủy trong `ty_le_huy`. Dùng cùng phép chuẩn hóa và điều kiện lọc đầu vào cho cả hai lượt. Giữ đủ các chuyến hủy để tính mẫu số tỷ lệ hủy.

**Quy tắc nào của nhóm nên chạy trước bước 4:** Chạy DQ-R03 để kiểm trạng thái, DQ-R05 và DQ-R06 để kiểm mã tài xế, DQ-R02 để kiểm miền giá cước, DQ-R11 để phát hiện khóa chuyến trùng và DQ-R12 cùng DQ-R14 để kiểm thời điểm chuyến cuối. Áp dụng cùng điều kiện trong cả quy trình huấn luyện và chấm điểm.

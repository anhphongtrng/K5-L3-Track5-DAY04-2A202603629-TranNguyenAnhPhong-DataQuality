---
name: caseco-dq-profile
description: "Lập hồ sơ CSV CaseCo theo sáu chiều. Dùng khi hỏi file này có vấn đề gì, cần kiểm tra chất lượng dữ liệu (data quality, profile CSV), hoặc yêu cầu sửa lỗi và làm sạch CSV CaseCo để chẩn đoán trước."
---

# Lập hồ sơ chất lượng dữ liệu CaseCo

Chỉ ra vấn đề theo dòng, kèm chiều chất lượng và bằng chứng, để owner dữ liệu quyết định cách xử lý.

## Các bước

1. Xác định bảng chuyến đi, thanh toán hoặc tài xế. Ghi tên tệp, số dòng dữ liệu, phạm vi thời gian và mốc trích nếu được cung cấp. Đánh số dòng từ 1 sau hàng tiêu đề, theo thứ tự gốc của từng tệp.
2. Kiểm tra tiêu đề và ô trống trước. Xem số giá trị khác nhau và khoảng giá trị của các cột số hoặc thời gian. Áp dụng sáu phép kiểm bên dưới cho các cột và bảng có sẵn. Ghi phần thiếu dữ liệu để đối chiếu là `Chưa kiểm được`.
3. Ghi nhận từng phát hiện với cột, giá trị gốc và căn cứ. Nếu một dòng vi phạm nhiều quy tắc, trình bày từng phát hiện và chỉ đếm dòng đó một lần trong tổng số dòng bị ảnh hưởng.

## Sáu câu hỏi, một cho mỗi chiều

| Chiều | Câu hỏi | Kiểm tra ở CaseCo |
|---|---|---|
| Chính xác | Giá trị có phản ánh đúng giao dịch thực tế? | Đối chiếu `gia_cuoc_vnd` với chứng từ hoặc số tiền nguồn đã xác nhận đơn vị. Giá dương dưới `5000` VND là dấu hiệu để rà thêm. Với giá bằng 0, kiểm tra `ma_khuyen_mai` và điều kiện miễn cước trước khi kết luận. |
| Đầy đủ | Trường bắt buộc có đủ trong phạm vi cần kiểm? | Với chuyến `hoan_thanh`, kiểm tra `gia_cuoc_vnd`, `tai_xe_id` và `ket_thuc_luc` có bị trống hoặc chỉ chứa khoảng trắng. Phân biệt thiếu cả cột với ô trống trong một dòng. |
| Nhất quán | Các trường mô tả cùng một sự kiện có khớp nhau? | So `ket_thuc_luc` với `dat_luc` và `ghi_nhan_luc` để phát hiện thứ tự thời gian mâu thuẫn ở chuyến hoàn thành. Nếu có cả hai bảng, ghép theo `chuyen_id` và chỉ đối chiếu phí với thanh toán thành công khi cùng đơn vị và cùng phạm vi tính tiền. |
| Kịp thời | Bản ghi có đến kho trong thời hạn? | Với chuyến hoàn thành, tính `ghi_nhan_luc` trừ `ket_thuc_luc`, theo giờ. So với ngưỡng được cung cấp hoặc dùng mốc tham chiếu 2 giờ của bài lab và ghi rõ mốc đã dùng. |
| Duy nhất | Một khóa định danh có xuất hiện nhiều lần? | Nhóm chuyến theo `chuyen_id` và thanh toán theo `thanh_toan_id`. Nếu trùng, dẫn cả số dòng trước và dòng lặp. Xác minh với danh mục tài xế nếu nghi hai mã khác nhau chỉ cùng một người. |
| Hợp lệ | Giá trị có đúng định dạng và miền cho phép? | Kiểm tra `kenh` thuộc `ung_dung`, `doi_tac`, `doanh_nghiep`, `trang_thai` của chuyến thuộc `hoan_thanh`, `huy`, `tai_xe_id` theo mẫu `TX` và 4 chữ số, và giá cước không âm. Kiểm tra `ket_thuc_luc` có đúng định dạng ngày giờ và không sau thời điểm trích nếu có mốc này. Đối với bảng thanh toán, kiểm `don_vi` theo đặc tả VND. |

## Phân biệt lỗi và nghi vấn

- **Lỗi:** Có giá trị gốc chứng minh quy tắc đã biết bị vi phạm. Ví dụ, chuyến `hoan_thanh` có `gia_cuoc_vnd` trống là lỗi Đầy đủ.
- **Nghi vấn:** Giá trị bất thường nhưng thiếu chứng từ hoặc quy tắc nghiệp vụ để kết luận. Ví dụ, giá cước dương rất thấp có thể do đơn vị nhập khác với đơn vị khai báo. Ghi rõ chứng từ hoặc xác nhận cần bổ sung.
- **Sạch:** Không phát hiện vấn đề trong các phép kiểm đã thực hiện. Ghi phạm vi đã kiểm để người đọc hiểu giới hạn của kết luận.

## Mẫu đầu ra

1. Tóm tắt tên tệp, số dòng đã kiểm, số dòng bị ảnh hưởng và phép kiểm còn thiếu đầu vào.
2. Dùng bảng **Chiều | Số lỗi | Số nghi vấn** với đủ sáu chiều. Ghi `0` khi đã kiểm và không có phát hiện. Đếm lỗi và nghi vấn riêng.
3. Dùng bảng **Tệp | Dòng | Kết luận | Chiều | Cột | Bằng chứng**. Với lỗi giữa hai dòng hoặc hai tệp, dẫn vị trí của cả hai. Ghi bước xác minh cần thiết cho từng nghi vấn.
4. Với bài 10 dòng, ghi kết quả theo thứ tự gốc cho cả những dòng sạch. Khi chỉ được yêu cầu tóm tắt cả bảng, vẫn giữ bảng chi tiết cho mọi phát hiện.

## Không làm

- Không ghi đè, sửa, xóa hoặc tạo bản CSV đã làm sạch, kể cả khi người dùng yêu cầu trực tiếp và công cụ có quyền ghi.
- Khi được yêu cầu sửa dữ liệu, trả báo cáo phát hiện và đề nghị owner nghiệp vụ xác nhận bằng chứng, quyết định xử lý và chuyển việc sửa về hệ thống nguồn.
- Không suy đoán giá trị đúng, tự điền ô trống hay tự chọn bản ghi trùng để giữ lại.

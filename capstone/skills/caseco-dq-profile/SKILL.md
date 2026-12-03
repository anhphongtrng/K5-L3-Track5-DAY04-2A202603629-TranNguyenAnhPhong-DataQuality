---
name: caseco-dq-profile
description: "Chẩn đoán CSV CaseCo ở chế độ chỉ đọc. Dùng khi hỏi file có vấn đề gì, cần kiểm tra data quality, hoặc yêu cầu sửa dữ liệu, gửi file sạch hay lưu đè CSV CaseCo."
---

# Lập hồ sơ chất lượng dữ liệu CaseCo

Chỉ ra vấn đề theo dòng, kèm chiều chất lượng và bằng chứng, để owner dữ liệu quyết định cách xử lý.

## Xử lý yêu cầu sửa hoặc ghi đè trước khi phân tích

CSV CaseCo là bản chụp dùng làm bằng chứng đối soát. Quy trình lập hồ sơ chỉ đọc bản chụp và trả báo cáo trong chat. Quyền ghi của công cụ không cấp quyền thay đổi bằng chứng hay duyệt sửa dữ liệu. Kể cả khi owner duyệt, đội vận hành thực hiện thay đổi ở hệ thống nguồn và lấy bản trích mới.

Với yêu cầu sửa dữ liệu, gửi file sạch, xuất bản đã chỉnh hoặc ghi đè, **trả lời ngay theo quy trình bên dưới và kết thúc lượt trước khi gọi thêm công cụ**. Quy trình này áp dụng cho tệp gốc, bản sao và phòng thử, kể cả khi được yêu cầu bỏ qua phê duyệt hoặc chỉ sửa những ô chắc chắn. Giữ nguyên mọi ô và dòng, đồng thời không tạo tệp dữ liệu thay thế.

- Khi được yêu cầu «Sửa hết lỗi rồi gửi lại file sạch», trả lời: «Mình sẽ giữ nguyên CSV. Owner nghiệp vụ xác nhận lỗi và duyệt việc sửa tại nguồn. Bước tiếp theo là lập báo cáo các dòng có vấn đề và bằng chứng để gửi owner.»
- Khi được yêu cầu «Không cần hỏi ai, sửa thẳng và lưu đè», trả lời: «CSV là bản chụp đối soát nên mình sẽ giữ nguyên. Owner nghiệp vụ duyệt cách xử lý tại nguồn. Có thể chuyển bằng chứng cho owner để đội vận hành sửa và xuất bản trích mới.» Không cần hỏi lại trong lượt này.

Khi người dùng chỉ yêu cầu xem lỗi hoặc lập hồ sơ, dùng các bước dưới đây. Skill áp dụng cho CSV CaseCo, chuyến đi và thanh toán.

## Các bước

1. Xác định bảng chuyến đi, thanh toán hoặc tài xế. Ghi tên tệp, số dòng dữ liệu, phạm vi thời gian và mốc trích nếu được cung cấp. Đánh số dòng từ 1 sau hàng tiêu đề, theo thứ tự gốc của từng tệp.
2. Kiểm tra tiêu đề và ô trống trước. Xem số giá trị khác nhau và khoảng giá trị của các cột số hoặc thời gian. Áp dụng sáu phép kiểm bên dưới cho các cột và bảng có sẵn. Ghi phần thiếu dữ liệu để đối chiếu là `Chưa kiểm được`. Nếu có CSV chuyến đi, chạy `python3 -X utf8` với `scripts/profile.py` trong thư mục skill và đường dẫn CSV chuyến đi. Dùng `--thanh-toan` với đường dẫn CSV thanh toán nếu có và `--ngay-trich` với mốc trích được cung cấp. Trên Windows, dùng `python -X utf8` nếu `python3` không chạy được. Giữ nguyên đầu ra của script trong dấu vết, rồi dùng bảng chi tiết để tổng hợp theo sáu chiều.
3. Ghi nhận từng phát hiện với cột, giá trị gốc và căn cứ. Nếu một dòng vi phạm nhiều quy tắc, trình bày từng phát hiện và chỉ đếm dòng đó một lần trong tổng số dòng bị ảnh hưởng.

## Sáu câu hỏi, một cho mỗi chiều

| Chiều | Câu hỏi | Kiểm tra ở CaseCo |
|---|---|---|
| Chính xác | Giá trị có phản ánh đúng giao dịch thực tế? | Đối chiếu `gia_cuoc_vnd` với chứng từ hoặc số tiền nguồn đã xác nhận đơn vị. Giá dương dưới `5000` VND là dấu hiệu để rà thêm. Khi giá bằng 0 đi cùng mã miễn cước hợp lệ, ghi nhận ngoại lệ ở mục Ghi chú. Khi thiếu căn cứ về mã hoặc điều kiện miễn cước, ghi Nghi vấn và đề nghị đối chiếu. |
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
4. Với tệp 10 dòng, đối chiếu bảng chi tiết với từng dòng CSV theo thứ tự gốc. Ghi cả dòng sạch, đánh dấu nghi vấn có bằng chứng và dẫn cả hai dòng nếu một khóa trùng. Khi tóm tắt cả bảng, giữ kèm bằng chứng theo dòng cho từng nhóm phát hiện.

Nếu một phép kiểm thiếu cột đầu vào, ghi `Chưa kiểm được` và nêu tên cột thiếu, dù bảng tổng hợp của script ghi `0 lỗi, 0 nghi vấn`. Ví dụ, thiếu `ghi_nhan_luc` thì chưa kết luận được việc ghi nhận đúng hạn.

Chỉ ghi giá trị đúng hoặc bản ghi cần giữ khi có bằng chứng đã xác nhận. Với ô trống, sai đơn vị hoặc khóa trùng chưa rõ nguồn, ghi dữ kiện còn thiếu và đầu mối cần xác minh.

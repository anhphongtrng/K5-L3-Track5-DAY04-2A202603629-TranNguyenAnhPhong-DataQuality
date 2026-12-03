# Phiếu săn lỗi · 10 dòng · Chu trình 1 · anhphongtrng

> File: `du-lieu/chuyen_di_10_dong.csv`. Làm theo cặp trong 8 phút, rồi đổi phiếu với cặp bên cạnh để chấm chéo.
> Mỗi dòng ghi đúng một trong ba chữ: **Lỗi** (chắc chắn sai theo một quy tắc đã biết), **Nghi vấn** (bất thường, cần nghiệp vụ xác nhận), **Sạch**.
> Dòng Lỗi hoặc Nghi vấn ghi một trong sáu chiều: Chính xác, Đầy đủ, Nhất quán, Kịp thời, Duy nhất, Hợp lệ. Bằng chứng là cột và giá trị cụ thể, không viết "trông lạ".
> Cột "Phe thấy đau nhất" ghi Marketing, Tài chính hoặc Data Science: lỗi này làm hỏng quyết định của ai.

| Dòng | Chuyến | Lỗi hay nghi vấn | Chiều | Bằng chứng | Phe thấy đau nhất |
|---|---|---|---|---|---|
| 1 | CX1001 | Sạch | — | Mã chuyến xuất hiện một lần. Ngày 22/11, đặt lúc `08:02`, kết thúc `08:31`, ghi nhận `08:32`. Giá cước `64000` VND. | — |
| 2 | CX1002 | Lỗi | Đầy đủ | `trang_thai = hoan_thanh` nhưng `gia_cuoc_vnd` trống, nên thiếu giá cước của chuyến khi tổng hợp. | Tài chính |
| 3 | CX1003 | Lỗi | Hợp lệ | `kenh = Doi tac` nằm ngoài danh mục `ung_dung`, `doi_tac`, `doanh_nghiep`. Báo cáo có thể tách chuyến này khỏi kênh đối tác. | Marketing |
| 4 | CX1004 | Lỗi | Nhất quán | Cùng ngày 22/11, `ket_thuc_luc = 08:05` sớm hơn `dat_luc = 08:20` đúng 15 phút. Hai mốc này cho thời lượng chuyến âm. | Data Science |
| 5 | CX1005 | Lỗi | Kịp thời | Từ `ket_thuc_luc = 2026-11-22 09:01` đến `ghi_nhan_luc = 2026-11-25 10:15` là 73 giờ 14 phút, vượt ngưỡng 2 giờ của script mẫu. Báo cáo ngày có thể thiếu chuyến khi chốt. | Marketing |
| 6 | CX1005 | Lỗi | Duy nhất | `chuyen_id = CX1005` đã xuất hiện ở dòng 5. Cả hai dòng có cùng tài xế, giờ đặt, giờ kết thúc và giá `112000` VND, nên tổng hợp theo dòng có thể đếm chuyến hai lần. | Tài chính |
| 7 | CX1007 | Nghi vấn | Chính xác | `gia_cuoc_vnd = 47` ở kênh `doi_tac`. Có khả năng giá được nhập theo nghìn đồng. Cần đối chiếu chứng từ hoặc dữ liệu nguồn để xác nhận số tiền và đơn vị. | Tài chính |
| 8 | CX1008 | Lỗi | Hợp lệ | `tai_xe_id = TX0023-B` sai mẫu `TX` theo sau bởi 4 chữ số. Cần đối chiếu danh mục tài xế để xác minh mã này có cùng chỉ người mang mã `TX0023` ở dòng 2 hay không. | Data Science |
| 9 | CX1009 | Lỗi | Hợp lệ | `ket_thuc_luc = 2026-12-22 09:05` nằm sau `ghi_nhan_luc = 2026-11-22 09:06` gần một tháng, dù chuyến đã ghi trạng thái `hoan_thanh`. Ngày kết thúc có thể đẩy chuyến sang kỳ báo cáo khác. | Marketing |
| 10 | CX1010 | Lỗi | Hợp lệ | `gia_cuoc_vnd = -45000` ở chuyến `hoan_thanh`, nằm ngoài miền giá cước không âm. Cộng trực tiếp giá này sẽ làm giảm tổng cước. | Tài chính |

**Cặp chấm chéo là:** Võ Sỹ Thái Sơn - SonVinUni

**Một dòng hai cặp ghi khác nhau, và nhóm chốt thế nào:* Khác nhau ở chuyến CX1007, người chấm chéo chọn Lỗi, chiều Chính xác, bằng chứng giá cước 47 ở kênh đối tác, phe thấy đau nhất là Tài chính. Chốt chọn Nghi vấn, chiều Chính xác, bằng chứng giá cước 47 ở kênh đối tác, phe thấy đau nhất là Tài chính. Nhóm chốt chọn Nghi vấn vì cần nghiệp vụ xác nhận giá cước và đơn vị tiền tệ.

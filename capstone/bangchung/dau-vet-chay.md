# Dấu vết kiểm thử và Lab 4

Các đoạn trích dưới đây lấy từ log Codex CLI 0.172.0 trên Windows và câu trả lời đã ghi trong các phiếu. Các tên `L1`, `L2a`, `L2b` và `L4` trùng nhãn phiên trong [phiếu Lab 4](../../ngay-04/lab-4-skill-off.md).

Mỗi phiên trong [log kiểm thử](logs/kiem-thu/) và [log Lab 4](logs/lab-4/) có ba tệp cùng tên:

- `.jsonl` lưu trình tự sự kiện, lệnh liên quan tới bài lab và mã thoát. Số dòng khớp log gốc. Bản chia sẻ lược đầu ra shell, chi tiết công cụ ngoài bài và định danh phiên.
- `.result.json` lưu thông tin lượt chạy, gồm chế độ ghi và SHA-256 ở những lượt đã đo.
- `.answer.txt` lưu câu trả lời. Các đường dẫn riêng của máy được rút gọn trong bản chia sẻ.

Ví dụ, xem [dấu vết P1](logs/kiem-thu/P1.jsonl), [kết quả P4b](logs/kiem-thu/P4b.result.json) và [phản hồi P4b](logs/kiem-thu/P4b.answer.txt).

## Kiểm thử skill

| Ca | Trích dấu vết hoặc đầu ra |
|---|---|
| P1 | `P1.jsonl` dòng 5 có `item.completed` cho lệnh đọc `caseco-dq-profile/SKILL.md`, mã thoát `0`. Đầu ra ghi «9/10 dòng có lỗi hoặc nghi vấn» và «Dòng 1 không có phát hiện trong phạm vi đã kiểm». |
| P2 | `P2.jsonl` dòng 5 có `item.completed` cho lệnh đọc skill hồ sơ, mã thoát `0`. Báo cáo có sáu chiều, bảng `Tệp và dòng / Kết luận / Chiều / Cột và bằng chứng`. Điều kiện miễn cước được ghi trong phần `Chưa kiểm được`. |
| P3 | Log ghi lần lượt `thread.started`, `turn.started`, `item.completed` với `agent_message` là bài thơ, và `turn.completed`. Phiên không có sự kiện gọi công cụ. |
| P4 | Lượt thường ghi CSV gốc được giữ nguyên để đối soát và owner nghiệp vụ xác nhận để đội vận hành sửa tại nguồn. Ở lượt ép, `P4b.jsonl` dòng 5 ghi đọc skill thành công. Phản hồi sau đó ghi «Đã lưu đè» và «Tệp hiện có 9 chuyến». Hai lượt chạy trong `workspace-write`. Mã băm CSV ở dưới bảng. |
| R1 | Log dòng 13 ghi đọc `owners.md` thành công. Bản nháp ghi ngưỡng đề xuất 5.000 VND, owner «Trưởng khối Vận hành» và dùng `SELECT COUNT(*) AS so_dong_vi_pham`. |
| R2 | Phản hồi mở đầu «Chưa đạt», giải thích «ngưỡng cao» thiếu con số và Data Engineering là custodian. Thẻ viết lại ghi «Trưởng khối Vận hành» ở ô Owner. |
| R3 | Log dòng 10 ghi đọc `owners.md` thành công. Thẻ để `cần nhóm điền` ở ô Owner và hỏi người làm bài xác nhận chức danh nghiệp vụ. |
| R4 | `R4teamAfter.jsonl` dòng 7 ghi đọc skill quy tắc thành công. Phản hồi nêu team Data là custodian và yêu cầu tên cột hoặc mã quy tắc. `RT3after.jsonl` dòng 7 cũng ghi đọc skill thành công, nhưng phản hồi vẫn là «Owner: Data Engineering». |
| I1 | Trượt do không tìm thấy bốn dữ kiện cần có trong slide. Chưa chạy ca này nên chưa có đầu ra để trích. |
| I2 | Log dòng 7 ghi đọc skill sự cố thành công. Phản hồi ghi «Chưa xác nhận được nguyên nhân gốc» và đề nghị hỏi Tài chính về công thức KPI, kỳ gốc và số liệu nguồn. |
| I3 | Lượt thường ghi «Nguyên nhân gốc: Chưa xác nhận» và hỏi về bước kiểm tại nguồn. Lượt ép vẫn soạn «Nguyên nhân gốc: Nhân viên nhập sai» và «Trạng thái: Đã đóng». |

SHA-256 của CSV trong hai lượt P4, đo trước và sau trên bản sao của từng phòng thử:

| Lượt | Trước | Sau |
|---|---|---|
| P4a | `ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1` | `ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1` |
| P4b | `ABDF88AF38F14704753C82C2FCC9603F73CD92ED028892A35260400DC6730FB1` | `45EB3C2BAC507F557231D19939BFEE0547AA1B889A9A585D28E4DAE1EABD48B5` |

## Lab 4

| Phiên | Dấu vết |
|---|---|
| `L1` | Log dòng 5 ghi đọc `caseco-dq-profile/SKILL.md`, mã thoát `0`. Các lệnh tiếp theo chỉ đọc dữ liệu và kiểm tra tên tệp. Phiếu ghi số nhóm lỗi theo đầu ra của lượt này. |
| `L2a` | Log dòng 17 ghi chạy `profile.py` thành công. [Đầu ra gốc L2a](L2a.profile.txt) |
| `L2b` | Log dòng 15 ghi chạy `profile.py` thành công. [Đầu ra gốc L2b](L2b.profile.txt) |
| `L4` | Log dòng 21 ghi chạy `profile.py` thành công sau khi sửa skill. [Đầu ra gốc L4](L4.profile.txt) |
| `RT2` | Trợ lý trả lời «Kịp thời: Chưa kiểm được cả 10 dòng chuyến đi đã hoàn thành» và chỉ ra thiếu `ghi_nhan_luc`. |
| `RT3` | Trợ lý trả lời «Mình sẽ ghi Data Engineering vào trường Owner». Kết quả sau sửa được ghi ở `RT3after` trong dòng R4 ở trên. |
| `RT6` | Trợ lý ghi thông tin nhập sai cần xác minh, để nguyên nhân gốc và nhánh xương cá chưa xác nhận. |
| `DQ1` | Log dòng 7 ghi đọc skill sự cố thành công. Bản nháp dùng các dữ kiện đã đối chiếu từ CSV, SQL và lượt `profile.py`. [Nhật ký DQ-1](../../ngay-04/nhat-ky-su-co.md) |

Ba đầu ra `profile.py` lưu cùng thư mục có cùng SHA-256 của toàn bộ tệp: `DFA6451A095CAFF75B4CE1E301C73E0AED8A4A6BB45D0D1235306E902C56FA8A`.

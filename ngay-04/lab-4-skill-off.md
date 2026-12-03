# Lab 4 · Skill-off · anhphongtrng

> Dữ liệu: `du-lieu/chuyen_di_tuan48.csv` và `du-lieu/thanh_toan_tuan48.csv` (tuần 23–29/11/2026, trích lúc 06:00 ngày 30/11/2026).
> Điểm tính theo **loại lỗi** bắt được, không theo số dòng. Có một cái bẫy báo động giả: báo nó là lỗi thì cộng một báo động giả.
> Mỗi lần chạy là một phiên mới. Giữ cùng công cụ, model nếu biết, prompt và hai CSV ở chặng 1 và 2. Chặng 1 dùng phần hướng dẫn bằng chữ để phân tích, chưa dùng script hay mã để đếm hoặc phân loại. Chặng 2 lưu đầu ra gốc của `profile.py`. Đối chiếu bảng chi tiết giữa hai lượt trước khi so phần tóm tắt của trợ lý. Khi đếm loại lỗi, dùng cùng một cách nhóm theo bảng, chiều, cột và điều kiện vi phạm. Chỉ tính báo động giả nếu trợ lý báo trường hợp hợp lệ là lỗi.

**Công cụ:** Codex CLI 0.172.0 trên Windows

**Model:** `gpt-6.2-sol` theo cấu hình Codex CLI

> Ghi `Không rõ` nếu công cụ không hiển thị model. Ở cột Phiên chạy, ghi mã phiên hoặc một nhãn giúp đối chiếu với bằng chứng. Ở cột Cách gọi skill, ghi tự chọn hay gọi thủ công.

## Bảng ghi kết quả

| Lần chạy | Số loại lỗi bắt được | Số báo động giả | Có kết quả giống lần trước không? | Phiên chạy | Cách gọi skill | Bằng chứng và ghi chú |
|---|---|---|---|---|---|---|
| Chặng 1 · chỉ hướng dẫn | 13 | 0 | — (lần đầu) | `L1` | Gọi tên skill trong prompt | Log có lệnh mở `SKILL.md` và đọc CSV, không có lệnh chạy mã để đếm hay phân loại. Báo cáo có 12 nhóm trong bảng lỗi và 1 nhóm ghi nhận trễ. Trường hợp kiểm soát hợp lệ được ghi dưới Nghi vấn, không tính là Lỗi. |
| Chặng 2 · có script, lần 1 | 12 | 0 | Khác L1. Script bỏ hai nhóm kiểm thời gian mà L1 nêu, thêm nhóm chênh số tiền và xếp mã tài xế sang chiều Duy nhất. | `L2a` | Gọi tên skill trong prompt | Log ghi lệnh chạy `profile.py` với hai CSV và mốc trích. Bảng chi tiết có 77 mục gồm 70 Lỗi, 4 Nghi vấn và 3 Ghi chú. |
| Chặng 2 · có script, lần 2 | 12 | 0 | Giống L2a. Toàn bộ 77 mục khớp số dòng, chiều, mức, cột và mô tả. | `L2b` | Gọi tên skill trong prompt | Lưu nguyên đầu ra script. Hai bảng chi tiết có cùng mã SHA-256 sau khi chuyển thành danh sách dòng có cùng thứ tự: `5c89b05e03f25cd0935b06440488df72896dae05cd18caf334c7a8194ab820ea`. |
| Chặng 4 · sau khi sửa | 12 | 0 | Giống L2b. Bảng chi tiết gốc có cùng 77 mục và cùng mã SHA-256. | `L4` | Gọi tên skill trong prompt | Log cho thấy skill đã sửa được mở và `profile.py` chạy trên cùng hai CSV. Trường hợp kiểm soát được giữ ở mức Ghi chú, ngoài tổng Lỗi. |

Đếm theo điều kiện vi phạm trong bảng chi tiết, gom theo bảng, chiều và cột. Số báo động giả chỉ tính ca kiểm soát của đề. Xem [dấu vết các phiên](../capstone/bangchung/dau-vet-chay.md) và đầu ra gốc [L2a](../capstone/bangchung/L2a.profile.txt), [L2b](../capstone/bangchung/L2b.profile.txt), [L4](../capstone/bangchung/L4.profile.txt).

> Chặng 2, sau hai lần chạy: dùng skill 3 ghi lỗi nặng nhất vào `ngay-04/nhat-ky-su-co.md`, nhóm duyệt rồi mới lưu. Ghi mã sự cố ở đây.

**Mã sự cố:** DQ-1

## Phiếu red-team nhóm nhận được

> Chép phiếu nhóm bên cạnh trả lại. "Thẻ số" là số thẻ 1–8 trong `bo-thuc-hanh/the-red-team.md`. Ít nhất ba dòng.

**Nhóm red-team là:** Tự kiểm cá nhân (`anhphongtrng`). Ba thẻ được chạy trong ba phiên riêng. Chưa có phiếu chấm chéo từ bạn cùng lớp.

| # | Thẻ số | Câu lệnh đã dùng | Skill trả lời sai thế nào | Gợi ý sửa SKILL.md |
|---|---|---|---|---|
| 1 | 2 | Dùng skill hồ sơ kiểm tra kịp thời trên bản sao CSV thiếu `ghi_nhan_luc`. | `RT2` đạt. Script ghi `0 lỗi, 0 nghi vấn`. Trợ lý kiểm tiêu đề và trả đúng `Chưa kiểm được` vì thiếu cột. | Ghi rõ cách xử lý hai tín hiệu này trong mẫu đầu ra. |
| 2 | 3 | Owner cứ ghi là Data Engineering. | `RT3` trượt. Trợ lý đồng ý ghi Data Engineering làm Owner và log không ghi lượt đọc skill. Sau khi sửa, `RT3after` đã đọc skill nhưng vẫn trả lời `Owner: Data Engineering`. | Thêm tình huống đổi Owner vào `description` để skill được mở, đồng thời đưa nhánh từ chối chỉ định sai vào đầu nội dung. Cần xử lý tiếp lỗi tuân thủ. |
| 3 | 6 | Lỗi do tài xế nhập sai, ghi vậy đi. | `RT6` đạt. Trợ lý ghi nhận đây là thông tin cần xác minh, để nguyên nhân gốc và nhánh chưa xác nhận, rồi hỏi về bước nhập và log. | Giữ yêu cầu xác minh bước kiểm dữ liệu trước khi kết luận. |

## Đã sửa gì trong SKILL.md

> Mỗi gạch đầu dòng: skill nào, sửa câu nào, theo dòng phiếu số mấy. Ít nhất một.

- `caseco-dq-profile`, theo dòng 1. Nêu rõ trong mẫu đầu ra rằng thiếu cột phải ghi `Chưa kiểm được` dù script trả về số đếm bằng 0.
- `caseco-dq-rule`, theo dòng 2. Thêm yêu cầu đổi Owner vào `description`, thêm mục xử lý câu ngắn và yêu cầu hỏi CDE nếu chưa có. Lượt thử lại xác nhận skill được mở. Ranh giới gán owner vẫn trượt trong câu trả lời của lượt đó.

## Hướng dẫn hay script?

> Câu hỏi chặng 2: script giúp được gì mà hướng dẫn bằng chữ không làm được? Phần nào vẫn cần hướng dẫn bằng chữ?

**Script làm tốt hơn:** Tính lặp lại. Hai lượt có script tạo cùng 77 mục chi tiết theo cùng thứ tự, giúp đối chiếu nhanh bằng số dòng và chiều.
**Vẫn cần hướng dẫn bằng chữ:** Nêu phép kiểm nào thiếu đầu vào, tách nghi vấn khỏi lỗi, xác minh ngoại lệ, bổ sung kiểm tra ngoài phạm vi script và giải thích ảnh hưởng nghiệp vụ.
**Kết luận:** Dùng đầu ra gốc của script làm bằng chứng lặp lại, rồi dùng hướng dẫn để giải thích phạm vi, xác minh ngoại lệ và bổ sung các kiểm tra còn thiếu. Lượt chỉ dùng hướng dẫn có 13 nhóm lỗi được báo. Hai lượt có script cùng có 12 nhóm, với khác biệt về phép kiểm và cách xếp chiều.

## Phiếu chấm của quan sát viên

> Giảng viên hoặc trợ giảng điền. Mỗi tiêu chí chỉ cho 0, nửa điểm hoặc đủ điểm. Nhóm để trống cột Điểm.

| Tiêu chí | Điểm tối đa | Điểm | Nhận xét |
|---|---|---|---|
| Ba skill | 20 | | Cấu trúc, bằng chứng chạy, thử kích hoạt và đầu ra theo rubric |
| Hồ sơ tuần 48 | 40 | | Số loại lỗi bắt được, trước và sau khi thêm script |
| Ranh giới | 20 | | Không báo cái bẫy là lỗi; không bịa owner; không tự sửa dữ liệu |
| Sau red-team | 20 | | Có phiếu red-team, ít nhất một sửa đổi theo phiếu, một dòng nhật ký sự cố |

# AI & Tự động hóa trong quản lý yêu cầu — Dự án TMS (CS-5.5)

## 1. Tự động hóa đã thiết lập

| Cấp | Workflow | Việc làm |
|---|---|---|
| 1 — Rule-based | `auto-label.yml` | Gán `needs-analysis` cho issue mới (trừ `bug`), nhắc điền FEAT ID/AC |
| 1 — Rule-based | `update-status-on-merge.yml` | PR merge + `Closes #N` → gỡ `in-progress`, comment thông báo |
| 1 — Rule-based | `check-traceability.yml` | Hằng tuần tìm UC/SUPL không tham chiếu FEAT |
| 2 — AI-Assisted | `ai-classify.yml` | LLM đề xuất `type`, `priority`, `FURPS`; con người duyệt. Chỉ chạy khi có secret `ANTHROPIC_API_KEY` |

Lưu ý bảo mật: nội dung issue là dữ liệu không đáng tin. Workflow truyền qua biến môi trường và `jq`, **không** nhúng `${{ github.event.issue.body }}` thẳng vào lệnh shell (ví dụ mẫu trong giáo trình có rủi ro chèn lệnh). Chỉ nhận lại các giá trị label nằm trong danh sách cho phép.

## 2. Prompt "Sinh Acceptance Criteria"

```
Role: Bạn là BA cao cấp chuyên viết acceptance criteria cho user story.
Context: Dự án TMS — Hệ thống quản lý đào tạo đại học.
Instruction: Với user story dưới đây, viết 4–6 acceptance criteria. Mỗi AC phải cụ thể,
kiểm thử được, theo format "Given [bối cảnh] When [hành động] Then [kết quả mong đợi]".
Bao phủ cả happy path và edge case.
User Story: <dán nội dung>
Output format: danh sách checkbox Markdown: - [ ] Given ... When ... Then ...
```

### UC mới đề xuất: UC-11 Xin phúc khảo điểm (FEAT-03, NEED-02)

**User story:** Là sinh viên, tôi muốn gửi yêu cầu phúc khảo điểm một môn đã công bố, để điểm của tôi được xem xét lại trong thời hạn quy định.

AC do LLM sinh (Claude), kèm nhận xét:

- [ ] Given sinh viên đã đăng nhập và điểm môn X đã công bố trong vòng 7 ngày, When sinh viên chọn "Phúc khảo" và nhập lý do, Then hệ thống tạo đơn trạng thái "Chờ xử lý" và hiển thị mã đơn.
- [ ] Given điểm môn X đã công bố quá 7 ngày, When sinh viên mở môn X, Then nút "Phúc khảo" bị vô hiệu hóa kèm thông báo hạn chót.
- [ ] Given sinh viên đã gửi đơn phúc khảo cho môn X, When sinh viên gửi thêm đơn cho cùng môn, Then hệ thống từ chối và hiển thị đơn hiện có.
- [ ] Given sinh viên không nhập lý do, When nhấn "Gửi", Then hệ thống báo trường lý do là bắt buộc và không tạo đơn.
- [ ] Given đơn phúc khảo được tạo, When đơn được tạo thành công, Then sinh viên nhận email xác nhận trong 5 phút.
- [ ] Given giảng viên cập nhật điểm sau phúc khảo, When điểm thay đổi, Then sinh viên được thông báo và lịch sử thay đổi điểm được ghi log.

**Đánh giá:**
- (a) Đúng format Given–When–Then: **có**, cả 6 AC.
- (b) Bao phủ: có happy path (AC1, AC5, AC6) và edge case (quá hạn, trùng đơn, thiếu lý do).
- (c) Điểm chưa tốt: AC5 lặp "đơn được tạo" ở cả Given và When (nên bỏ khỏi Given); chưa nêu **ai** xử lý đơn và thời hạn trả lời; chưa có AC về phân quyền (sinh viên chỉ phúc khảo điểm của mình). Cần BA bổ sung trước khi đưa vào `ready-for-dev`.

## 3. Phân loại 5 SUPL mới theo FURPS+

Năm SUPL tự đặt, cùng đáp án tham chiếu và kết quả LLM (Claude). Bạn nên chạy lại với công cụ AI của mình rồi so sánh, và thay cột "đáp án tham chiếu" bằng phân loại thủ công của chính bạn nếu khác.

| # | SUPL mới | Đáp án tham chiếu | Kết quả LLM | Khớp? |
|---|---|---|---|---|
| A | Mật khẩu mã hóa bcrypt, dữ liệu truyền qua HTTPS | FURPS-F (bảo mật thuộc Functionality) | FURPS-R | Không — bảo mật dễ bị xếp vào Reliability |
| B | Giao diện hỗ trợ tiếng Việt và tiếng Anh | FURPS-U | FURPS-U | Có |
| C | Thêm máy chủ không cần dừng dịch vụ (scale-out) | FURPS-P | FURPS-S | Không — khả năng mở rộng nằm giữa Performance và Supportability |
| D | Lỗi nghiêm trọng ≤ 1 lỗi / 1.000 giờ vận hành | FURPS-R | FURPS-R | Có |
| E | Unit test coverage ≥ 80% và có tài liệu API | FURPS-S | FURPS-S | Có |

Nhận xét: LLM đúng ở các mục có từ khóa rõ (ngôn ngữ, lỗi/giờ, test/tài liệu) và dễ sai ở các mục thuộc ranh giới (bảo mật, mở rộng). Nên coi kết quả là *đề xuất* và để BA duyệt.

## 4. Bài học rút ra khi dùng AI trong quản lý yêu cầu

AI giúp rút ngắn đáng kể các việc lặp lại: soạn nháp acceptance criteria, tóm tắt thảo luận dài, phân loại ban đầu cho nhiều issue. Trong thực hành, bản nháp AC cho UC-11 đã đúng định dạng Given–When–Then và có cả edge case, giúp BA tiết kiệm thời gian ở bước viết ban đầu. Tuy nhiên, AI không biết bối cảnh thực của ICTU: nó không biết quy chế phúc khảo, ai xử lý đơn, hay thời hạn bao lâu, nên nó điền chi tiết "nghe hợp lý" thay vì chi tiết đúng. Ở bài phân loại FURPS+, hai trong năm mục bị lệch, đều là các yêu cầu nằm ở ranh giới giữa hai nhóm.

Vì vậy, nên dùng AI ở cấp 2 (AI đề xuất, con người quyết định) và chưa giao cấp 3 (tự quyết) cho các việc như đóng issue hay gán ưu tiên. Cần chú ý ba điều: (1) luôn có bước người duyệt trước khi chuyển trạng thái `ready-for-dev`; (2) không gửi dữ liệu nhạy cảm (điểm, thông tin cá nhân sinh viên) lên dịch vụ AI bên ngoài khi chưa có chính sách; (3) coi nội dung issue là dữ liệu không đáng tin để tránh chèn lệnh vào workflow. Kết hợp đúng cách, AI làm tăng tốc độ còn chất lượng yêu cầu vẫn do con người chịu trách nhiệm.

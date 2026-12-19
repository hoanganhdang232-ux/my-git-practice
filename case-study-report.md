# Báo cáo Case Study 5 — Thiết lập hệ thống quản lý yêu cầu cho TMS

**Sinh viên:** Đặng Hoàng Anh · **Mã SV:** DTC245200360

## CS-5.1 Chọn công cụ

**Lựa chọn:** GitHub Issues & Projects làm công cụ chính (Phương án A), Notion lưu BRD/SRS; Jira là phương án dự phòng (xem [jira-setup.md](jira-setup.md)).

| Tiêu chí (Section 5.2) | Đánh giá cho TMS |
|---|---|
| Quy mô | 25 UC, 12 người: nằm trong ngưỡng GitHub xử lý tốt (< 100 yêu cầu) |
| Chi phí | Miễn phí; Jira Free đủ ≤ 10 user, team 12 người sẽ phải trả phí |
| Tích hợp | Git/CI sẵn có; PR liên kết trực tiếp với Issue |
| Traceability | Task list + cross-reference + workflow kiểm tra hằng tuần bù cho việc thiếu kiểm tra tự động |
| Hạn chế đã biết | Không có custom field thật, workflow không có điều kiện chuyển trạng thái: giảm nhẹ bằng labels + Projects custom fields + Actions |

**Cấu trúc đã thiết lập**
- Ánh xạ tháp: NEED = Issue + label `NEED-xx` + Milestone; FEAT = label `feature`; UC = `use-case`; SUPL = `non-functional` + `FURPS-*`.
- Labels: 5 nhóm (loại, NEED, ưu tiên, trạng thái, FURPS+) — xem [labels-guide.md](labels-guide.md).
- Kanban 6 cột: Backlog → In Analysis → Specified → In Development → In Review → Done — xem [project-board-guide.md](project-board-guide.md).
- Ảnh chụp: *(chèn ảnh chụp màn hình Labels, Milestones, Board của bạn tại đây)*.

## CS-5.2 / CS-5.3 Nhập yêu cầu và truy vết

- Đã soạn sẵn 24 Issues (3 NEED, 6 FEAT, 10 UC, 5 SUPL) trong `issues/`, tạo bằng `scripts/create-issues.sh`.
- Liên kết NEED → FEAT → UC bằng task list và dòng "FEAT ID"/"NEED gốc"; SUPL → UC và FEAT ghi trong từng Issue.
- Kiểm tra GAP: `python3 scripts/check_traceability.py` → **0 cảnh báo**. Trên GitHub dùng workflow Check Traceability hoặc tìm kiếm `is:issue label:use-case -"FEAT-"` (bộ lọc `-"..."` loại trừ từ khóa).
- Kết quả: không có UC thiếu FEAT; không có SUPL thiếu UC. Hai điểm cần theo dõi nằm ở mục 5 của [traceability-matrix.md](traceability-matrix.md).

## CS-5.4 Dashboard và báo cáo

**Project Views (GitHub):**

| View | Cấu hình | Trả lời câu hỏi |
|---|---|---|
| Kanban | Board, group by Status | Số UC theo trạng thái |
| UC theo FEAT | Table, filter `label:use-case`, group by NEED | Số UC theo FEAT/NEED |
| Ưu tiên | Table, group by Priority | Tỉ lệ Must / Should / Could |

**Báo cáo hằng tuần cho PO:** workflow `check-traceability.yml` chạy sáng thứ Hai; với Jira thì dùng Filter Subscription (xem jira-setup.md mục 6).

**PO nhìn thấy gì và biết dự án có đi đúng hướng không:**
- Số UC theo từng cột: nếu Backlog/In Analysis phình to còn Specified rỗng thì BA đang là nút thắt.
- Số UC `blocked` và thời gian một UC nằm yên ở cùng một cột (quá 2 tuần là dấu hiệu kẹt).
- Tỉ lệ Must-have đã Done so với kế hoạch của milestone hiện tại: nếu Phase 1 còn nhiều P0 chưa xong khi gần hạn thì có rủi ro.
- Số cảnh báo truy vết: tăng nghĩa là yêu cầu mới đang được thêm mà không có người sở hữu.
- Số Change Request mới/tuần: nhiều CR sau khi chốt baseline cho thấy yêu cầu chưa ổn định.

## CS-5.5 AI và tự động hóa

Xem [ai-automation.md](ai-automation.md): workflow tự động, prompt sinh AC cho UC-11 (Xin phúc khảo điểm), phân loại 5 SUPL mới và báo cáo bài học rút ra (200–300 từ).

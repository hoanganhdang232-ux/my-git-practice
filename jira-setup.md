# Thiết lập quản lý yêu cầu trên Jira (Phương án B) — Dự án TMS

Tài liệu hướng dẫn cấu hình Jira Cloud (gói Free, ≤ 10 user) tương ứng Section 5.4. Jira chỉ cấu hình được trên giao diện web; tài liệu này là bản thiết kế để làm theo và chụp màn hình.

## 1. Project

Projects → Create project → **Scrum**; Name `TMS — Hệ thống Quản lý Đào tạo (ICTU)`; Key `TMS`.

## 2. Ánh xạ tháp yêu cầu → Issue Type

| Tầng | Issue Type | Ghi chú |
|---|---|---|
| NEED | Epic | 1 Epic cho mỗi NEED |
| FEAT | Story + label `feature` | Epic Link → NEED |
| UC | Story | Có field FEAT ID |
| SUPL | Task + label `non-functional` | Có field FURPS+ Type |
| CR | Custom type **Change Request** | Workflow riêng |

## 3. Custom fields

| Field | Kiểu | Giá trị |
|---|---|---|
| NEED ID | Select (single) | NEED-01..03 |
| FEAT ID | Select (single) | FEAT-00..05 |
| Kano Category | Select (single) | Basic, Performance, Delighter, Indifferent, Reverse |
| MoSCoW Priority | Select (single) | Must-have, Should-have, Could-have, Won't-have |
| Stakeholder | Select (multiple) | Sinh viên, Giảng viên, Phòng Đào tạo, Cố vấn học tập |
| FURPS+ Type | Select (single) | F, U, R, P, S |
| Acceptance Criteria | Paragraph | Danh sách AC |

Thêm các field vào screen của Story, Task, Change Request (Project settings → Screens / Fields).

## 4. Workflow "RE Lifecycle"

```
Proposed → In Analysis → Specified → In Development → In Review → Done
    └──────────→ Rejected (không khả thi)            In Review → In Development (bug)
                 Done → In Analysis (thay đổi yêu cầu)
```

| Transition | Ai được phép | Validator (bắt buộc) | Post function |
|---|---|---|---|
| Proposed → In Analysis | Nhóm `ba-team` | Có FEAT ID hoặc NEED ID | Gán assignee = BA phụ trách |
| In Analysis → Specified | Nhóm `ba-team` | Acceptance Criteria, MoSCoW, FEAT ID không trống | Ghi ngày đặc tả (Specified date) |
| Specified → In Development | Dev lead | Đã có assignee | Gán label `in-progress` |
| In Development → In Review | Developer | Có PR/branch liên kết; Acceptance Criteria không trống | Thông báo cho nhóm `qa-team` |
| In Review → Done | QA Lead | Resolution được đặt; mọi sub-task đã Done | Ghi ngày hoàn thành |
| Proposed/In Analysis → Rejected | PO | Bắt buộc nhập comment lý do | Đóng issue với Resolution = Won't Do |

**Workflow Change Request:** Submitted → Impact Analysis → CCB Review → Approved / Rejected → Implemented → Verified → Closed.

## 5. Issue Links (truy vết)

- NEED → FEAT: Epic Link.
- FEAT → UC: link `relates to` + field FEAT ID.
- UC → SUPL: link `relates to` ở Task SUPL; field FEAT ID liệt kê FEAT liên quan.
- UC → Test Case: `is tested by` (cần Xray).

## 6. Truy vấn JQL phát hiện GAP

```sql
-- 1. UC không có FEAT ID
type = Story AND "FEAT ID" IS EMPTY AND labels != feature

-- 2. UC không thuộc Epic nào
type = Story AND "Epic Link" IS EMPTY AND labels != feature

-- 3. SUPL chưa có FURPS+ Type
type = Task AND labels = non-functional AND "FURPS+ Type" IS EMPTY

-- 4. UC Must-have chưa có người nhận
type = Story AND "MoSCoW Priority" = "Must-have" AND assignee IS EMPTY

-- 5. Đã Specified quá 2 tuần chưa chuyển sang In Development
type = Story AND status = Specified AND updated <= -2w
```

### Đáp án các câu tự kiểm tra / câu hỏi củng cố

```sql
-- 5.4 Câu 2: Story thuộc NEED-01, Must-have, In Analysis, quá 5 ngày chưa cập nhật
type = Story AND "Epic Link" = NEED-01 AND "MoSCoW Priority" = "Must-have"
  AND status = "In Analysis" AND updated <= -5d

-- 5.6 Câu 14a: UC đã Specified nhưng quá 10 ngày chưa sang Development
type = Story AND status = Specified AND updated <= -10d

-- 5.6 Câu 14b: SUPL chưa điền FURPS+ Type
type = Task AND labels = non-functional AND "FURPS+ Type" IS EMPTY

-- 5.6 Câu 14c: FEAT không có UC con nào liên kết "relates to"
-- JQL gốc của Jira không kiểm tra được "không có liên kết"; cần ScriptRunner:
type = Story AND labels = feature AND issueFunction not in hasLinks("relates to")
```

**Validators gợi ý cho In Development → In Review (5.4 Câu 3):** (1) có Pull Request liên kết; (2) Acceptance Criteria không trống; (3) mọi sub-task (code, unit test) ở trạng thái Done.

**Filter + Subscription cho Trưởng phòng Đào tạo (5.4 Câu 4):** filter `type = Story AND "Epic Link" = NEED-01 ORDER BY status ASC`; Filters → Details → Subscribe → lịch *Weekly, Monday 08:00*, người nhận là Trưởng phòng Đào tạo (hoặc nhóm `stakeholders`).

## 7. Dashboard "TMS — RE Dashboard"

| Gadget | Cấu hình | Người xem |
|---|---|---|
| Filter Results | UC ở In Analysis/Specified | BA |
| Two Dimensional Filter | Hàng = FEAT ID, cột = Status | PO |
| Pie Chart | Nhóm theo MoSCoW Priority | Sponsor |
| Issue Statistics | Theo Assignee | Team lead |
| Created vs Resolved | 30 ngày gần nhất | PO |
| Sprint Burndown | Sprint hiện tại | Cả team |

## 8. Checklist nghiệm thu (bài 5.4.10)

- [ ] Project Scrum `TMS`, issue type Change Request.
- [ ] ≥ 5 custom fields hiển thị trên screen.
- [ ] 3 Epic, ≥ 10 issue (3 FEAT, 5 UC, 2 SUPL) điền đủ field.
- [ ] Issue Links đủ: UC–FEAT, SUPL–UC/FEAT.
- [ ] Workflow ≥ 6 trạng thái, ≥ 2 validators.
- [ ] ≥ 3 JQL phát hiện GAP; 1 filter có subscription tuần.
- [ ] Dashboard ≥ 4 gadget.

# Hướng dẫn GitHub Projects (Kanban) — Dự án TMS

> GitHub Projects **chỉ tạo được trên giao diện GitHub** (hoặc `gh project`). Tài liệu này là hướng dẫn thao tác; sau khi làm xong hãy chụp màn hình Board làm minh chứng.

## 1. Tạo Project

1. Vào repo → tab **Projects** → **New project**.
2. Chọn template **Board** (Kanban), đặt tên `TMS — Requirement Tracker`.
3. Nhấn **Create**.

## 2. Cấu hình 6 cột (trường Status)

| # | Cột | Ý nghĩa | Label đi kèm |
|---|---|---|---|
| 1 | **Backlog** | Đã ghi nhận, chưa ưu tiên | — |
| 2 | **In Analysis** | BA đang phân tích, viết AC | `needs-analysis` |
| 3 | **Specified** | Đã đặc tả, sẵn sàng cho dev | `ready-for-dev` |
| 4 | **In Development** | Dev đang code (có branch/PR) | `in-progress` |
| 5 | **In Review** | QA test, PR đang review | — |
| 6 | **Done** | Đã merge, đã verify | (issue closed) |

Cài đặt: **Project → ⋯ → Settings → Status** → thêm/sửa 6 giá trị đúng thứ tự.

## 3. Trường tùy chỉnh (Custom fields) — ưu điểm của Projects mới

| Field | Kiểu | Giá trị |
|---|---|---|
| Priority | Single select | P0, P1, P2, P3 |
| NEED | Single select | NEED-01, NEED-02, NEED-03 |
| Type | Single select | NEED, FEAT, UC, SUPL, CR, Bug |

## 4. Thêm Issues vào Board

- Cách 1: **Add item** → gõ `#` → chọn issue.
- Cách 2 (tự động, khuyến nghị): bật workflow **Auto-add to project** với bộ lọc `is:issue label:use-case` (và tương tự cho `feature`, `non-functional`).

## 5. Built-in Automation (Project → ⋯ → Workflows)

| Workflow | Cấu hình |
|---|---|
| Auto-add to project | Repo `tms-requirements`, filter `is:issue label:use-case` → Status = **Backlog** |
| Item closed | Set Status = **Done** |
| Item reopened | Set Status = **In Analysis** |
| Pull request merged | Set Status = **In Review** |

## 6. Views gợi ý

| View | Kiểu | Mục đích |
|---|---|---|
| Kanban | Board, group by Status | Theo dõi hằng ngày |
| UC theo FEAT | Table, filter `label:use-case`, group by NEED | Truy vết nhanh |
| Roadmap | Roadmap theo Milestone | Báo cáo cho PO |

## 7. Checklist nghiệm thu

- [ ] Board có đủ 6 cột đúng thứ tự.
- [ ] 24 Issues (3 NEED, 6 FEAT, 10 UC, 5 SUPL) đã nằm trên Board.
- [ ] Tạo thử UC mới có label `use-case` → tự vào cột Backlog.
- [ ] Đóng thử 1 Issue → card tự chuyển sang Done.

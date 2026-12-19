# TMS Requirements — Quản lý Yêu cầu Hệ thống Quản lý Đào tạo

> **Sinh viên:** Đặng Hoàng Anh · **Mã SV:** DTC245200360 · **Trường:** ICTU
> **Môn học:** Phân tích và Quản lý Yêu cầu (AMS331) · **Bài thực hành:** Chương 5 — Công cụ hỗ trợ quản lý yêu cầu (GitHub Issues & Projects)

Repository quản lý yêu cầu của dự án **TMS (Training Management System)** bằng **Issues, Issue Templates, Labels, Milestones, GitHub Projects và GitHub Actions**.

## Thông tin dự án

- **Thời gian:** 12 tháng · **Team:** 12 người (3 BA, 5 Dev, 2 QA, 1 PO, 1 RE Lead)
- **Mô hình:** Hybrid (upfront planning + Agile/Scrum)
- **Công cụ RM:** GitHub Issues & Projects (Phương án A, miễn phí) + Notion cho BRD/SRS

## Phân cấp yêu cầu

| Tầng | Mã | Trong GitHub |
|---|---|---|
| NEED | `NEED-xx` | Issue + label `NEED-xx` + Milestone |
| FEAT | `FEAT-xx` | Issue (Epic) + label `feature` |
| UC | `UC-xx` | Issue + label `use-case` |
| SUPL | `SUPL-xx` | Issue + label `non-functional` + `FURPS-*` |

Quy mô hiện tại: **3 NEED · 6 FEAT · 10 UC · 5 SUPL**.

```
NEED-01 Tự động hóa đăng ký môn học
 ├── FEAT-00 Đăng nhập & xác thực ─ UC-01
 ├── FEAT-01 Đăng ký môn học trực tuyến ─ UC-03, UC-04   (SUPL-01, SUPL-02)
 ├── FEAT-02 Xếp thời khóa biểu tự động ─ UC-05
 └── FEAT-04 Quản lý danh mục môn học ─ UC-02            (SUPL-04)
NEED-02 Minh bạch thông tin đào tạo
 └── FEAT-03 Tra cứu CTĐT & lịch sử đăng ký ─ UC-06, UC-07, UC-08
NEED-03 Cảnh báo học vụ sớm
 └── FEAT-05 Cảnh báo học vụ sớm ─ UC-09, UC-10          (SUPL-05)
```

## Trạng thái yêu cầu (Kanban)

`Backlog → In Analysis → Specified → In Development → In Review → Done`

| Cột | Label | Ý nghĩa |
|---|---|---|
| Backlog | — | Đã ghi nhận, chưa ưu tiên |
| In Analysis | `needs-analysis` | BA đang phân tích |
| Specified | `ready-for-dev` | Đã có Acceptance Criteria |
| In Development | `in-progress` | Dev đang code |
| In Review | — | QA test / review PR |
| Done | (closed) | Đã merge, đã verify |

`blocked` có thể gắn ở bất kỳ cột nào.

## Bảy hoạt động RM trong repo này

| Hoạt động | Thực hiện bằng |
|---|---|
| Versioning | Lịch sử chỉnh sửa Issue + Git history của `issues/` và `docs/` |
| Baselining | Milestone đóng băng (Phase 1/2/3) |
| Change Control | Template **Change Request** + label `change-request` |
| Status Tracking | Projects Kanban 6 cột + labels trạng thái |
| Traceability | Task list, tham chiếu `#N`, [ma trận truy vết](docs/traceability-matrix.md), workflow Check Traceability |
| Prioritization | Labels `P0`–`P3` + MoSCoW |
| Communication | Notification của GitHub, Project views |

## Quy ước đặt tên Issue

`[MÃ] Tên yêu cầu ngắn gọn` — ví dụ `[UC-03] Đăng ký môn học`, `[CR-01] ...`, `[BUG] ...`. Mỗi PR phải mention ít nhất một Issue (`Closes #N`).

## Cấu trúc thư mục

```
tms-requirements/
├── .github/
│   ├── ISSUE_TEMPLATE/      # 4 template + config.yml
│   └── workflows/           # check-traceability, auto-label, update-status-on-merge, ai-classify
├── docs/                    # labels, milestones, project board, ma trận truy vết, tổng quan
├── issues/                  # nội dung 24 Issues (NEED/FEAT/UC/SUPL)
├── scripts/                 # setup-repo.sh, create-issues.sh, check_traceability.py
└── README.md
```

## Bắt đầu nhanh

1. Tạo repo `tms-requirements` trên GitHub, đẩy toàn bộ thư mục này lên nhánh `main`.
2. Thay `OWNER` trong `.github/ISSUE_TEMPLATE/config.yml` bằng tên tài khoản GitHub của bạn:
   `sed -i 's/OWNER/ten-github-cua-ban/g' .github/ISSUE_TEMPLATE/config.yml`
3. Cài [GitHub CLI](https://cli.github.com), chạy `gh auth login`, rồi:
   ```bash
   bash scripts/setup-repo.sh      # tạo labels + 3 milestones
   bash scripts/create-issues.sh   # tạo 24 issues
   ```
4. Tạo Project Kanban theo [docs/project-board-guide.md](docs/project-board-guide.md) và bật Built-in Automation.
5. Điền số Issue vào [ma trận truy vết](docs/traceability-matrix.md); chụp màn hình Board làm minh chứng.
6. Vào tab **Actions** → chạy thủ công **Check Traceability** để kiểm tra.

## Tài liệu

| Tài liệu | Nội dung |
|---|---|
| [requirements-overview.md](docs/requirements-overview.md) | Bảng tổng hợp 24 yêu cầu |
| [labels-guide.md](docs/labels-guide.md) | Bộ labels và quy tắc dùng |
| [milestones-plan.md](docs/milestones-plan.md) | Kế hoạch 3 phase |
| [project-board-guide.md](docs/project-board-guide.md) | Kanban và automation |
| [traceability-matrix.md](docs/traceability-matrix.md) | Ma trận truy vết NEED–FEAT–UC–SUPL |
| [jira-setup.md](docs/jira-setup.md) | Phương án B: custom fields, workflow, JQL, dashboard trên Jira |
| [ai-automation.md](docs/ai-automation.md) | Prompt, AC do AI sinh, phân loại SUPL, bài học dùng AI |
| [case-study-report.md](docs/case-study-report.md) | Báo cáo CS-5.1 đến CS-5.5 |

---
*Đặng Hoàng Anh — DTC245200360 — AMS331, ICTU*

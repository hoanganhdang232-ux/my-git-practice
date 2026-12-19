# Tổng quan Yêu cầu & 24 Issues — Dự án TMS

Tài liệu liệt kê **24 yêu cầu** (3 NEED, 6 FEAT, 10 UC, 5 SUPL) của TMS. Nội dung đầy đủ của từng Issue nằm trong thư mục [`issues/`](../issues).

## Cách tạo Issues

**Tự động (khuyến nghị)** — cần [GitHub CLI](https://cli.github.com):

```bash
gh auth login
bash scripts/setup-repo.sh     # labels + milestones
bash scripts/create-issues.sh   # 24 issues
```

**Thủ công:** Issues → New issue → chọn template → copy nội dung từ file `issues/<MÃ>.md` → gán labels + milestone như bảng dưới.

> Số Issue (#N) do GitHub sinh ra — hãy điền vào [traceability-matrix.md](traceability-matrix.md) sau khi tạo.

## Bảng tổng hợp

| Mã | Tiêu đề | Loại | Priority | Milestone | Labels | Nội dung |
|---|---|---|---|---|---|---|
| NEED-01 | Tự động hóa đăng ký môn học | NEED | P0-Critical | Phase 1 — MVP | `NEED-01`, `P0-Critical`, `needs-analysis` | [issues/NEED-01.md](../issues/NEED-01.md) |
| NEED-02 | Minh bạch thông tin đào tạo | NEED | P1-High | Phase 2 — Enhanced | `NEED-02`, `P1-High`, `needs-analysis` | [issues/NEED-02.md](../issues/NEED-02.md) |
| NEED-03 | Cảnh báo học vụ sớm | NEED | P2-Medium | Phase 3 — Advanced | `NEED-03`, `P2-Medium`, `needs-analysis` | [issues/NEED-03.md](../issues/NEED-03.md) |
| FEAT-00 | Đăng nhập & xác thực | FEAT | P0-Critical | Phase 1 — MVP | `feature`, `NEED-01`, `P0-Critical`, `needs-analysis`, `FURPS-F` | [issues/FEAT-00.md](../issues/FEAT-00.md) |
| FEAT-01 | Đăng ký môn học trực tuyến | FEAT | P0-Critical | Phase 1 — MVP | `feature`, `NEED-01`, `P0-Critical`, `needs-analysis`, `FURPS-F` | [issues/FEAT-01.md](../issues/FEAT-01.md) |
| FEAT-02 | Xếp thời khóa biểu tự động | FEAT | P1-High | Phase 1 — MVP | `feature`, `NEED-01`, `P1-High`, `needs-analysis`, `FURPS-F` | [issues/FEAT-02.md](../issues/FEAT-02.md) |
| FEAT-03 | Tra cứu chương trình đào tạo & lịch sử đăng ký | FEAT | P1-High | Phase 2 — Enhanced | `feature`, `NEED-02`, `P1-High`, `needs-analysis`, `FURPS-F` | [issues/FEAT-03.md](../issues/FEAT-03.md) |
| FEAT-04 | Quản lý danh mục môn học | FEAT | P0-Critical | Phase 1 — MVP | `feature`, `NEED-01`, `P0-Critical`, `needs-analysis`, `FURPS-F` | [issues/FEAT-04.md](../issues/FEAT-04.md) |
| FEAT-05 | Cảnh báo học vụ sớm | FEAT | P2-Medium | Phase 3 — Advanced | `feature`, `NEED-03`, `P2-Medium`, `needs-analysis`, `FURPS-F` | [issues/FEAT-05.md](../issues/FEAT-05.md) |
| UC-01 | Đăng nhập hệ thống | UC | P0-Critical | Phase 1 — MVP | `use-case`, `NEED-01`, `P0-Critical`, `needs-analysis` | [issues/UC-01.md](../issues/UC-01.md) |
| UC-02 | Quản lý danh mục môn học | UC | P0-Critical | Phase 1 — MVP | `use-case`, `NEED-01`, `P0-Critical`, `needs-analysis` | [issues/UC-02.md](../issues/UC-02.md) |
| UC-03 | Đăng ký môn học | UC | P0-Critical | Phase 1 — MVP | `use-case`, `NEED-01`, `P0-Critical`, `needs-analysis` | [issues/UC-03.md](../issues/UC-03.md) |
| UC-04 | Hủy đăng ký môn học | UC | P1-High | Phase 1 — MVP | `use-case`, `NEED-01`, `P1-High`, `needs-analysis` | [issues/UC-04.md](../issues/UC-04.md) |
| UC-05 | Xếp thời khóa biểu tự động | UC | P1-High | Phase 1 — MVP | `use-case`, `NEED-01`, `P1-High`, `needs-analysis` | [issues/UC-05.md](../issues/UC-05.md) |
| UC-06 | Xem lịch sử đăng ký | UC | P1-High | Phase 2 — Enhanced | `use-case`, `NEED-02`, `P1-High`, `needs-analysis` | [issues/UC-06.md](../issues/UC-06.md) |
| UC-07 | Tra cứu chương trình đào tạo | UC | P1-High | Phase 2 — Enhanced | `use-case`, `NEED-02`, `P1-High`, `needs-analysis` | [issues/UC-07.md](../issues/UC-07.md) |
| UC-08 | Xem dashboard tiến độ học tập | UC | P2-Medium | Phase 2 — Enhanced | `use-case`, `NEED-02`, `P2-Medium`, `needs-analysis` | [issues/UC-08.md](../issues/UC-08.md) |
| UC-09 | Phát hiện sinh viên có nguy cơ học vụ | UC | P2-Medium | Phase 3 — Advanced | `use-case`, `NEED-03`, `P2-Medium`, `needs-analysis` | [issues/UC-09.md](../issues/UC-09.md) |
| UC-10 | Gửi cảnh báo học vụ | UC | P2-Medium | Phase 3 — Advanced | `use-case`, `NEED-03`, `P2-Medium`, `needs-analysis` | [issues/UC-10.md](../issues/UC-10.md) |
| SUPL-01 | Hiệu năng — phản hồi ≤ 2s với 5.000 CCU | SUPL | P1-High | Phase 3 — Advanced | `non-functional`, `NEED-01`, `P1-High`, `needs-analysis`, `FURPS-P` | [issues/SUPL-01.md](../issues/SUPL-01.md) |
| SUPL-02 | Độ tin cậy — sẵn sàng 99,5% trong đợt đăng ký | SUPL | P1-High | Phase 3 — Advanced | `non-functional`, `NEED-01`, `P1-High`, `needs-analysis`, `FURPS-R` | [issues/SUPL-02.md](../issues/SUPL-02.md) |
| SUPL-03 | Khả dụng — dùng được trên điện thoại, không cần hướng dẫn | SUPL | P1-High | Phase 2 — Enhanced | `non-functional`, `NEED-01`, `NEED-02`, `P1-High`, `needs-analysis`, `FURPS-U` | [issues/SUPL-03.md](../issues/SUPL-03.md) |
| SUPL-04 | Khả bảo trì — nhật ký thay đổi dữ liệu danh mục | SUPL | P2-Medium | Phase 2 — Enhanced | `non-functional`, `NEED-01`, `P2-Medium`, `needs-analysis`, `FURPS-S` | [issues/SUPL-04.md](../issues/SUPL-04.md) |
| SUPL-05 | Hiệu năng — quét cảnh báo học vụ toàn trường ≤ 30 phút | SUPL | P2-Medium | Phase 3 — Advanced | `non-functional`, `NEED-03`, `P2-Medium`, `needs-analysis`, `FURPS-P` | [issues/SUPL-05.md](../issues/SUPL-05.md) |

## Thống kê

| Loại | Số lượng |
|---|---|
| NEED | 3 |
| FEAT | 6 |
| UC | 10 |
| SUPL | 5 |
| **Tổng** | **24** |

| Priority | Số lượng |
|---|---|
| P0-Critical | 7 |
| P1-High | 10 |
| P2-Medium | 7 |
| P3-Low | 0 |

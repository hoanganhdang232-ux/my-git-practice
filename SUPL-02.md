## Loại SUPL

Reliability (FURPS-R)

## FEAT liên quan

- FEAT-01: Đăng ký môn học trực tuyến

## UC liên quan

- UC-03: Đăng ký môn học

## Mô tả

Trong các đợt đăng ký, hệ thống phải sẵn sàng tối thiểu 99,5% thời gian; dữ liệu đăng ký không được mất khi có sự cố.

## Acceptance Criteria

- [ ] Giám sát uptime ≥ 99,5% trong cửa sổ đăng ký.
- [ ] Khôi phục dữ liệu đăng ký (RPO ≤ 5 phút) khi sự cố.

## Cách kiểm thử

- Chaos test trên staging (tắt một node ứng dụng).
- Kiểm thử khôi phục từ bản sao lưu.

## Độ ưu tiên / Milestone

- Priority: P1-High
- Milestone: Phase 3 — Advanced

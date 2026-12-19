## Loại SUPL

Performance (FURPS-P)

## FEAT liên quan

- FEAT-01: Đăng ký môn học trực tuyến
- FEAT-02: Xếp thời khóa biểu tự động

## UC liên quan

- UC-03: Đăng ký môn học
- UC-04: Hủy đăng ký môn học

## Mô tả

Hệ thống phải phản hồi trong ≤ 2 giây với tối đa 5.000 người dùng đồng thời trong giờ cao điểm đăng ký môn học.

## Acceptance Criteria

- [ ] Performance test JMeter: 5.000 CCU, thời gian phản hồi trung bình ≤ 2s, percentile 95 ≤ 3s.
- [ ] Test được thực hiện trước mỗi đợt đăng ký.

## Cách kiểm thử

- Dùng JMeter script `tests/performance/registration-load-test.jmx`.
- Chạy trên môi trường staging có cấu hình tương đương production.

## Độ ưu tiên / Milestone

- Priority: P1-High
- Milestone: Phase 3 — Advanced

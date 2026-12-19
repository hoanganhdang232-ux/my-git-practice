# Kế hoạch Milestones — Dự án TMS

TMS kéo dài 12 tháng, chia làm 3 Milestone. **Milestone = Baseline**: sau khi chốt, mọi thay đổi phạm vi phải đi qua Issue `[CR-xx]`.

> Tạo bằng `bash scripts/setup-repo.sh` hoặc **Issues → Milestones → New milestone**.

| Milestone | Thời gian | Trọng tâm |
|---|---|---|
| Phase 1 — MVP | Tháng 1–4 | NEED-01: FEAT-00, FEAT-01, FEAT-02, FEAT-04 |
| Phase 2 — Enhanced | Tháng 5–8 | NEED-02: FEAT-03; SUPL về khả dụng, bảo trì |
| Phase 3 — Advanced | Tháng 9–12 | NEED-03: FEAT-05; SUPL hiệu năng, độ tin cậy |

> Ghi chú: SUPL-01/02 (hiệu năng, độ tin cậy) thuộc Phase 3 vì cần chạy kiểm thử tải sau khi chức năng ổn định; tuy nhiên được thiết kế từ Phase 1.

## Phase 1 — MVP

**Mục tiêu:** sinh viên đăng nhập, xem danh mục môn, đăng ký/hủy môn và xem thời khóa biểu.

| Mã | Tên yêu cầu | Loại |
|---|---|---|
| NEED-01 | Tự động hóa đăng ký môn học | NEED |
| FEAT-00 | Đăng nhập & xác thực | FEAT |
| FEAT-01 | Đăng ký môn học trực tuyến | FEAT |
| FEAT-02 | Xếp thời khóa biểu tự động | FEAT |
| FEAT-04 | Quản lý danh mục môn học | FEAT |
| UC-01 | Đăng nhập hệ thống | UC |
| UC-02 | Quản lý danh mục môn học | UC |
| UC-03 | Đăng ký môn học | UC |
| UC-04 | Hủy đăng ký môn học | UC |
| UC-05 | Xếp thời khóa biểu tự động | UC |

**Definition of Done**

- [ ] Toàn bộ Issue của milestone được đóng.
- [ ] Sinh viên đăng nhập và đăng ký môn end-to-end trên staging.
- [ ] Acceptance Criteria của từng UC đã được QA kiểm thử đạt.

## Phase 2 — Enhanced

**Mục tiêu:** minh bạch thông tin đào tạo cho sinh viên; hoàn thiện khả dụng và nhật ký.

| Mã | Tên yêu cầu | Loại |
|---|---|---|
| NEED-02 | Minh bạch thông tin đào tạo | NEED |
| FEAT-03 | Tra cứu chương trình đào tạo & lịch sử đăng ký | FEAT |
| UC-06 | Xem lịch sử đăng ký | UC |
| UC-07 | Tra cứu chương trình đào tạo | UC |
| UC-08 | Xem dashboard tiến độ học tập | UC |
| SUPL-03 | Khả dụng — dùng được trên điện thoại, không cần hướng dẫn | SUPL |
| SUPL-04 | Khả bảo trì — nhật ký thay đổi dữ liệu danh mục | SUPL |

**Definition of Done**

- [ ] Sinh viên tra cứu được CTĐT, lịch sử đăng ký, dashboard tiến độ.
- [ ] Giao diện dùng tốt trên điện thoại (SUPL-03).

## Phase 3 — Advanced

**Mục tiêu:** cảnh báo học vụ sớm và kiểm chứng phi chức năng.

| Mã | Tên yêu cầu | Loại |
|---|---|---|
| NEED-03 | Cảnh báo học vụ sớm | NEED |
| FEAT-05 | Cảnh báo học vụ sớm | FEAT |
| UC-09 | Phát hiện sinh viên có nguy cơ học vụ | UC |
| UC-10 | Gửi cảnh báo học vụ | UC |
| SUPL-01 | Hiệu năng — phản hồi ≤ 2s với 5.000 CCU | SUPL |
| SUPL-02 | Độ tin cậy — sẵn sàng 99,5% trong đợt đăng ký | SUPL |
| SUPL-05 | Hiệu năng — quét cảnh báo học vụ toàn trường ≤ 30 phút | SUPL |

**Definition of Done**

- [ ] Cảnh báo học vụ gửi đúng đối tượng trong 24 giờ.
- [ ] Kiểm thử tải SUPL-01 và độ tin cậy SUPL-02 đạt tiêu chí.

## Quy trình đóng băng Baseline

1. Hết giai đoạn, RE Lead rà soát Issue còn mở của milestone.
2. Đóng milestone (**Close milestone**) → ghi chú "Baseline đã chốt" trong mô tả.
3. Mọi thay đổi sau đó: tạo Issue từ template **Change Request** → CCB duyệt → gắn vào milestone phù hợp.

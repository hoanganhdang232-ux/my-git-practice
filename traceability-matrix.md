# Ma trận Truy vết Yêu cầu — Dự án TMS

Truy vết **NEED → FEAT → UC → SUPL**. Cột *Issue GitHub* để trống cho đến khi Issue được tạo thật — **không điền số giả**; sau khi chạy `scripts/create-issues.sh`, hãy điền số `#N` thực.

## 1. NEED → FEAT

| NEED | Nhu cầu | FEAT | Milestone | Issue GitHub |
|---|---|---|---|---|
| NEED-01 | Tự động hóa đăng ký môn học | FEAT-00, FEAT-01, FEAT-02, FEAT-04 | Phase 1 — MVP | _(chưa tạo)_ |
| NEED-02 | Minh bạch thông tin đào tạo | FEAT-03 | Phase 2 — Enhanced | _(chưa tạo)_ |
| NEED-03 | Cảnh báo học vụ sớm | FEAT-05 | Phase 3 — Advanced | _(chưa tạo)_ |

## 2. FEAT → UC

| FEAT | Tên | NEED cha | UC con | SUPL liên quan | Milestone | Issue GitHub |
|---|---|---|---|---|---|---|
| FEAT-00 | Đăng nhập & xác thực | NEED-01 | UC-01 | SUPL-03 | Phase 1 — MVP | _(chưa tạo)_ |
| FEAT-01 | Đăng ký môn học trực tuyến | NEED-01 | UC-03, UC-04 | SUPL-01, SUPL-02 | Phase 1 — MVP | _(chưa tạo)_ |
| FEAT-02 | Xếp thời khóa biểu tự động | NEED-01 | UC-05 | SUPL-01, SUPL-03 | Phase 1 — MVP | _(chưa tạo)_ |
| FEAT-03 | Tra cứu chương trình đào tạo & lịch sử đăng ký | NEED-02 | UC-06, UC-07, UC-08 | SUPL-03 | Phase 2 — Enhanced | _(chưa tạo)_ |
| FEAT-04 | Quản lý danh mục môn học | NEED-01 | UC-02 | SUPL-04 | Phase 1 — MVP | _(chưa tạo)_ |
| FEAT-05 | Cảnh báo học vụ sớm | NEED-03 | UC-09, UC-10 | SUPL-05 | Phase 3 — Advanced | _(chưa tạo)_ |

## 3. UC → FEAT

| UC | Tên | FEAT cha | NEED gốc | SUPL | Priority | Issue GitHub |
|---|---|---|---|---|---|---|
| UC-01 | Đăng nhập hệ thống | FEAT-00 | NEED-01 | SUPL-03 | P0-Critical | _(chưa tạo)_ |
| UC-02 | Quản lý danh mục môn học | FEAT-04 | NEED-01 | SUPL-04 | P0-Critical | _(chưa tạo)_ |
| UC-03 | Đăng ký môn học | FEAT-01 | NEED-01 | SUPL-01, SUPL-02 | P0-Critical | _(chưa tạo)_ |
| UC-04 | Hủy đăng ký môn học | FEAT-01 | NEED-01 | SUPL-01 | P1-High | _(chưa tạo)_ |
| UC-05 | Xếp thời khóa biểu tự động | FEAT-02 | NEED-01 | SUPL-03 | P1-High | _(chưa tạo)_ |
| UC-06 | Xem lịch sử đăng ký | FEAT-03 | NEED-02 | SUPL-03 | P1-High | _(chưa tạo)_ |
| UC-07 | Tra cứu chương trình đào tạo | FEAT-03 | NEED-02 | SUPL-03 | P1-High | _(chưa tạo)_ |
| UC-08 | Xem dashboard tiến độ học tập | FEAT-03 | NEED-02 | SUPL-03 | P2-Medium | _(chưa tạo)_ |
| UC-09 | Phát hiện sinh viên có nguy cơ học vụ | FEAT-05 | NEED-03 | SUPL-05 | P2-Medium | _(chưa tạo)_ |
| UC-10 | Gửi cảnh báo học vụ | FEAT-05 | NEED-03 | SUPL-05 | P2-Medium | _(chưa tạo)_ |

## 4. SUPL

| SUPL | Yêu cầu | FURPS+ | FEAT | UC | Issue GitHub |
|---|---|---|---|---|---|
| SUPL-01 | Hiệu năng — phản hồi ≤ 2s với 5.000 CCU | FURPS-P | FEAT-01, FEAT-02 | UC-03, UC-04 | _(chưa tạo)_ |
| SUPL-02 | Độ tin cậy — sẵn sàng 99,5% trong đợt đăng ký | FURPS-R | FEAT-01 | UC-03 | _(chưa tạo)_ |
| SUPL-03 | Khả dụng — dùng được trên điện thoại, không cần hướng dẫn | FURPS-U | FEAT-00, FEAT-02, FEAT-03 | UC-01, UC-05, UC-06, UC-07, UC-08 | _(chưa tạo)_ |
| SUPL-04 | Khả bảo trì — nhật ký thay đổi dữ liệu danh mục | FURPS-S | FEAT-04 | UC-02 | _(chưa tạo)_ |
| SUPL-05 | Hiệu năng — quét cảnh báo học vụ toàn trường ≤ 30 phút | FURPS-P | FEAT-05 | UC-09, UC-10 | _(chưa tạo)_ |

## 5. Kiểm tra GAP (kết quả phân tích)

- [x] Mỗi FEAT đều có NEED cha (6/6).
- [x] Mỗi UC đều có FEAT cha (10/10).
- [x] Mỗi FEAT đều có ít nhất 1 UC con (6/6).
- [x] Mỗi SUPL đều liên kết ít nhất 1 FEAT và 1 UC (5/5).
- [x] Mỗi UC đều có ít nhất 1 SUPL liên quan (10/10).

**Yêu cầu cần theo dõi**

| Mã | Vấn đề | Hành động đề xuất |
|---|---|---|
| — | FEAT chưa có SUPL nào gắn kèm | Không có. |
| FEAT-05 | Gợi ý cải thiện bằng AI chưa có SUPL về độ chính xác/giải thích được | Bổ sung SUPL ở Phase 3 trước khi đưa AI vào |

## 6. Kiểm tra tự động

- `python3 scripts/check_traceability.py` — chạy cục bộ.
- Workflow [check-traceability.yml](../.github/workflows/check-traceability.yml) chạy mỗi sáng thứ Hai (hoặc thủ công trong tab **Actions**): quét tài liệu và tìm UC/SUPL không tham chiếu FEAT trên Issues thật.
- JQL tương đương nếu chuyển sang Jira: `type = Story AND "FEAT ID" IS EMPTY AND labels != feature`.

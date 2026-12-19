# Hướng dẫn sử dụng Labels — Dự án TMS

Bộ **Labels** chuẩn của repository `tms-requirements`. Labels dùng để *mô phỏng custom fields* của Jira (loại yêu cầu, NEED, ưu tiên, trạng thái, FURPS+).

> Labels tạo bằng `bash scripts/setup-repo.sh` (cần GitHub CLI) hoặc thủ công tại **Issues → Labels → New label**.

## 1. Loại yêu cầu (bắt buộc đúng 1 label)

| Label | Ý nghĩa | Màu |
|---|---|---|
| `feature` | FEAT — Tính năng sản phẩm | `#0E8A16` |
| `use-case` | UC — Ca sử dụng | `#1D76DB` |
| `non-functional` | SUPL — Yêu cầu phi chức năng | `#F9D0C4` |
| `bug` | Báo lỗi | `#D73A4A` |
| `change-request` | CR — Yêu cầu thay đổi | `#B60205` |

## 2. Mức NEED

| Label | Nhu cầu nghiệp vụ | Màu |
|---|---|---|
| `NEED-01` | Tự động hóa đăng ký môn học | `#0B2E59` |
| `NEED-02` | Minh bạch thông tin đào tạo | `#0B2E59` |
| `NEED-03` | Cảnh báo học vụ sớm | `#0B2E59` |

## 3. Mức ưu tiên (nên có đúng 1 label)

| Label | Ý nghĩa | MoSCoW | Màu |
|---|---|---|---|
| `P0-Critical` | Must-have, blocker | Must | `#B60205` |
| `P1-High` | Must-have nhưng không blocker | Must | `#D93F0B` |
| `P2-Medium` | Should-have | Should | `#FBCA04` |
| `P3-Low` | Could-have / Nice-to-have | Could | `#0E8A16` |

## 4. Trạng thái

| Label | Ý nghĩa | Cột Board tương ứng | Màu |
|---|---|---|---|
| `needs-analysis` | Cần BA phân tích | In Analysis | `#5319E7` |
| `ready-for-dev` | Đã sẵn sàng để dev code | Specified | `#006B75` |
| `in-progress` | Đang được thực hiện | In Development | `#FBCA04` |
| `blocked` | Bị chặn bởi dependency | (bất kỳ) | `#D73A4A` |

## 5. FURPS+

| Label | Ý nghĩa | Màu |
|---|---|---|
| `FURPS-F` | Functionality | `#BFDADC` |
| `FURPS-U` | Usability | `#BFDADC` |
| `FURPS-R` | Reliability | `#BFDADC` |
| `FURPS-P` | Performance | `#BFDADC` |
| `FURPS-S` | Supportability | `#BFDADC` |

## 6. Quy tắc

- [ ] Mỗi Issue có **đúng 1** label *loại yêu cầu*.
- [ ] FEAT/UC/SUPL phải gắn label **NEED** tương ứng để truy vết.
- [ ] Mỗi Issue có 1 label *ưu tiên* và 1 label *trạng thái*.
- [ ] Label `FURPS-*` gắn cho SUPL (bắt buộc) và FEAT (khi cần).
- [ ] Không tự tạo label ngoài bộ chuẩn khi chưa thống nhất với nhóm.

## 7. Tìm kiếm nhanh (GitHub search)

| Câu hỏi | Bộ lọc trong ô Search của Issues |
|---|---|
| UC nào đang ở In Analysis? | `is:open label:use-case label:needs-analysis` |
| FEAT nào đang bị blocked? | `is:open label:feature label:blocked` |
| UC Must-have của NEED-01 | `label:use-case label:NEED-01 label:P0-Critical` |
| SUPL về hiệu năng | `label:non-functional label:FURPS-P` |

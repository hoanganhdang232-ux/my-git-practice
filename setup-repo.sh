#!/usr/bin/env bash
# Tạo labels và milestones cho repository hiện tại (cần GitHub CLI: https://cli.github.com).
# Chạy:  gh auth login   rồi   bash scripts/setup-repo.sh
set -uo pipefail

echo "== Labels =="
gh label create "feature" --color 0E8A16 --description "FEAT — Tính năng sản phẩm" --force
gh label create "use-case" --color 1D76DB --description "UC — Ca sử dụng" --force
gh label create "non-functional" --color F9D0C4 --description "SUPL — Yêu cầu phi chức năng" --force
gh label create "bug" --color D73A4A --description "Báo lỗi" --force
gh label create "change-request" --color B60205 --description "CR — Yêu cầu thay đổi" --force
gh label create "NEED-01" --color 0B2E59 --description "Tự động hóa đăng ký môn học" --force
gh label create "NEED-02" --color 0B2E59 --description "Minh bạch thông tin đào tạo" --force
gh label create "NEED-03" --color 0B2E59 --description "Cảnh báo học vụ sớm" --force
gh label create "P0-Critical" --color B60205 --description "Must-have, blocker" --force
gh label create "P1-High" --color D93F0B --description "Must-have (không blocker)" --force
gh label create "P2-Medium" --color FBCA04 --description "Should-have" --force
gh label create "P3-Low" --color 0E8A16 --description "Could-have / Nice-to-have" --force
gh label create "needs-analysis" --color 5319E7 --description "Cần BA phân tích" --force
gh label create "ready-for-dev" --color 006B75 --description "Đã sẵn sàng để dev code" --force
gh label create "in-progress" --color FBCA04 --description "Đang được thực hiện" --force
gh label create "blocked" --color D73A4A --description "Bị chặn bởi dependency" --force
gh label create "FURPS-F" --color BFDADC --description "Functionality" --force
gh label create "FURPS-U" --color BFDADC --description "Usability" --force
gh label create "FURPS-R" --color BFDADC --description "Reliability" --force
gh label create "FURPS-P" --color BFDADC --description "Performance" --force
gh label create "FURPS-S" --color BFDADC --description "Supportability" --force

echo "== Milestones =="
REPO=$(gh repo view --json nameWithOwner -q .nameWithOwner)
gh api "repos/$REPO/milestones" -f title="Phase 1 — MVP" -f description="NEED-01: FEAT-00, FEAT-01, FEAT-02, FEAT-04. Tháng 1-4." >/dev/null || echo "Milestone \"Phase 1 — MVP\" đã tồn tại hoặc lỗi"
gh api "repos/$REPO/milestones" -f title="Phase 2 — Enhanced" -f description="NEED-02: FEAT-03. Tháng 5-8." >/dev/null || echo "Milestone \"Phase 2 — Enhanced\" đã tồn tại hoặc lỗi"
gh api "repos/$REPO/milestones" -f title="Phase 3 — Advanced" -f description="NEED-03: FEAT-05 và SUPL hiệu năng/tin cậy. Tháng 9-12." >/dev/null || echo "Milestone \"Phase 3 — Advanced\" đã tồn tại hoặc lỗi"
echo "Hoàn tất."

#!/usr/bin/env python3
"""Kiểm tra truy vết yêu cầu trong các file Markdown (docs/, issues/).

Quy tắc:
  - FEAT phải tham chiếu NEED.
  - UC   phải tham chiếu FEAT.
  - SUPL phải tham chiếu FEAT hoặc UC.
  - NEED nên liệt kê ít nhất một FEAT.
Phát hiện bằng cách đọc từng file issues/*.md (tên file = mã yêu cầu).
Chỉ in ::warning, luôn thoát mã 0 trừ khi dùng --strict.
"""
import glob, os, re, sys

CODE = re.compile(r"\b(NEED|FEAT|UC|SUPL)-(\d{2})\b")
strict = "--strict" in sys.argv

def warn(msg):
    print(f"::warning::{msg}")

problems = 0
count = {"NEED": 0, "FEAT": 0, "UC": 0, "SUPL": 0}
all_codes = set()

for path in sorted(glob.glob("issues/*.md")):
    code = os.path.splitext(os.path.basename(path))[0]
    kind = code.split("-")[0]
    with open(path, encoding="utf-8-sig") as f:
        text = f.read()
    refs = {f"{k}-{n}" for k, n in CODE.findall(text)} - {code}
    all_codes.add(code)
    count[kind] += 1
    need_kind = {"FEAT": "NEED", "UC": "FEAT", "NEED": "FEAT"}.get(kind)
    if need_kind and not any(r.startswith(need_kind + "-") for r in refs):
        problems += 1
        warn(f"{path}: {code} chưa tham chiếu {need_kind}.")
    if kind == "SUPL" and not any(r.startswith(("FEAT-", "UC-")) for r in refs):
        problems += 1
        warn(f"{path}: {code} chưa tham chiếu FEAT/UC.")

# Mã được tham chiếu nhưng không tồn tại
for path in sorted(glob.glob("issues/*.md")):
    with open(path, encoding="utf-8-sig") as f:
        text = f.read()
    for k, n in CODE.findall(text):
        c = f"{k}-{n}"
        if c not in all_codes:
            problems += 1
            warn(f"{path}: tham chiếu đến {c} nhưng không có issues/{c}.md")

print("Đã kiểm tra: " + ", ".join(f"{v} {k}" for k, v in count.items()))
print(f"Phát hiện {problems} cảnh báo truy vết." if problems else "Không phát hiện vấn đề truy vết nào.")
sys.exit(1 if (strict and problems) else 0)

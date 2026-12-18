#!/usr/bin/env python3
"""Python runner and input validator for tax-pit-payroll-05kk-2026."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "040",
  "slug": "tax-pit-payroll-05kk-2026",
  "title": "Tính khấu trừ Thuế TNCN biểu 5 bậc (15,5tr/6,2tr) và lập 05/KK-TNCN",
  "description": "Tính thuế TNCN từ tiền lương, tiền công năm 2026 theo mức giảm trừ gia cảnh mới (15,5 triệu/tháng cho bản thân và 6,2 triệu/tháng cho mỗi người phụ thuộc) và biểu thuế lũy tiến 5 bậc, lập tờ khai 05/KK-TNCN đúng hạn.",
  "category": "Thuế & Kế toán Doanh nghiệp 2026",
  "language": "vi",
  "nd30Compliant": true,
  "inputsRequired": [
    {
      "field": "Bảng lương & phụ cấp chi trả",
      "detail": "Tổng thu nhập chi trả thực tế trong kỳ, tách riêng các khoản miễn thuế (ăn ca, điện thoại, trang phục theo định mức)."
    },
    {
      "field": "Danh sách người phụ thuộc",
      "detail": "Số lượng người phụ thuộc đã đăng ký thành công mã số thuế/định danh và thời gian bắt đầu/kết thúc giảm trừ."
    },
    {
      "field": "Bảo hiểm bắt buộc",
      "detail": "Phần BHXH, BHYT, BHTN người lao động phải đóng (10,5% trên lương đóng bảo hiểm)."
    },
    {
      "field": "Hồ sơ lao động vãng lai",
      "detail": "Danh sách cá nhân không ký HĐLĐ hoặc HĐLĐ < 3 tháng có tổng mức chi trả >= 2 triệu đồng/lần và bản cam kết 08/CK-TNCN (nếu có)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Xác định Thu nhập chịu thuế và các khoản miễn thuế",
      "actions": [
        "Tổng hợp thu nhập thực trả trong tháng (lương chính, thưởng, hoa hồng, phụ cấp).",
        "Loại trừ các khoản không tính vào thu nhập chịu thuế TNCN: phụ cấp ăn trưa/giữa ca, phụ cấp điện thoại, công tác phí, trang phục trong định mức quy định."
      ]
    },
    {
      "stepTitle": "Tính các khoản giảm trừ gia cảnh 2026 và bảo hiểm",
      "actions": [
        "Áp dụng giảm trừ bản thân: 15.500.000 đồng/tháng.",
        "Áp dụng giảm trừ người phụ thuộc: 6.200.000 đồng/người/tháng (chỉ tính cho người phụ thuộc đã đăng ký hợp lệ), cộng các khoản BHXH/BHYT/BHTN 10,5% và đóng góp từ thiện hợp lệ."
      ]
    },
    {
      "stepTitle": "Tính thuế TNCN theo biểu 5 bậc hoặc khấu trừ 10%",
      "actions": [
        "Với HĐLĐ >= 3 tháng (cá nhân cư trú): Thu nhập tính thuế = Thu nhập chịu thuế - Tổng các khoản giảm trừ; áp dụng biểu thuế lũy tiến 5 bậc.",
        "Với HĐLĐ < 3 tháng hoặc không ký HĐLĐ chi trả >= 2.000.000 đồng/lần: khấu trừ 10% (trừ khi cá nhân có cam kết 08/CK-TNCN đủ điều kiện và đã có MST)."
      ]
    },
    {
      "stepTitle": "Lập Tờ khai Mẫu 05/KK-TNCN theo kỳ tháng hoặc quý",
      "actions": [
        "Tổng hợp số lượng lao động, tổng thu nhập chịu thuế và tổng số thuế đã khấu trừ vào các chỉ tiêu [16] đến [33] trên Mẫu 05/KK-TNCN.",
        "Lưu ý: Nếu trong tháng/quý KHÔNG phát sinh khấu trừ thuế TNCN của bất kỳ cá nhân nào thì không phải nộp tờ khai 05/KK-TNCN kỳ đó."
      ]
    },
    {
      "stepTitle": "Nộp tiền thuế và cấp chứng từ khấu trừ điện tử",
      "actions": [
        "Nộp tiền thuế TNCN vào NSNN (tiểu mục 1001) đúng hạn ngày 20 tháng sau (khai tháng) hoặc ngày cuối tháng đầu quý sau (khai quý).",
        "Phát hành Chứng từ khấu trừ thuế TNCN điện tử cho các cá nhân vãng lai bị khấu trừ 10% hoặc người lao động nghỉ việc có yêu cầu."
      ]
    }
  ],
  "rules": [
    "Thu nhập tính thuế = Thu nhập chịu thuế - (15.500.000 + 6.200.000 x Số NPT + Bảo hiểm bắt buộc 10,5% + Quỹ hưu trí tự nguyện/Từ thiện hợp lệ).",
    "Cá nhân cư trú không ký HĐLĐ hoặc HĐLĐ < 3 tháng: Khấu trừ 10% cho mỗi lần chi trả >= 2.000.000 đồng.",
    "Cá nhân không cư trú tại Việt Nam: Khấu trừ thuế suất toàn phần 20% trên thu nhập phát sinh tại Việt Nam."
  ],
  "pitfalls": [
    "Vẫn áp dụng mức giảm trừ cũ 11 triệu / 4,4 triệu và biểu thuế 7 bậc cũ cho kỳ lương năm 2026.",
    "Nhận bản cam kết 08/CK-TNCN của lao động thời vụ nhưng cá nhân đó chưa có mã số thuế (hoặc thu nhập nơi khác) khiến cam kết vô hiệu.",
    "Quên tính thuế TNCN cho các khoản phúc lợi chi trực tiếp bằng tiền hoặc hiện vật cho cá nhân cụ thể (vé máy bay khứ hồi, tiền thuê nhà vượt 15% tổng thu nhập chịu thuế)."
  ],
  "checklist": [
    "Bảng tính lương và khấu trừ thuế TNCN chi tiết từng nhân viên (áp dụng 15,5tr/6,2tr và biểu 5 bậc).",
    "Tờ khai 05/KK-TNCN (XML/PDF) khớp với tổng thuế khấu trừ trên bảng lương.",
    "Danh sách người phụ thuộc hợp lệ và bản cam kết 08/CK-TNCN đã kiểm tra điều kiện.",
    "Chứng từ nộp NSNN tiểu mục 1001 và chứng từ khấu trừ thuế TNCN điện tử đã cấp."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())

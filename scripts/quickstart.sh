#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="040"
SKILL_SLUG="tax-pit-payroll-05kk-2026"
REPO_URL="https://github.com/vbc-official/tax-pit-payroll-05kk-2026.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Bảng lương & phụ cấp chi trả" "Tổng thu nhập chi trả thực tế trong kỳ, tách riêng các khoản miễn thuế (ăn ca, điện thoại, trang phục theo định mức)."
  printf '  - %s: %s\n' "Danh sách người phụ thuộc" "Số lượng người phụ thuộc đã đăng ký thành công mã số thuế/định danh và thời gian bắt đầu/kết thúc giảm trừ."
  printf '  - %s: %s\n' "Bảo hiểm bắt buộc" "Phần BHXH, BHYT, BHTN người lao động phải đóng (10,5% trên lương đóng bảo hiểm)."
  printf '  - %s: %s\n' "Hồ sơ lao động vãng lai" "Danh sách cá nhân không ký HĐLĐ hoặc HĐLĐ < 3 tháng có tổng mức chi trả >= 2 triệu đồng/lần và bản cam kết 08/CK-TNCN (nếu có)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Bảng tính lương và khấu trừ thuế TNCN chi tiết từng nhân viên (áp dụng 15,5tr/6,2tr và biểu 5 bậc)."
  printf '%s\n' "2. [ ] Tờ khai 05/KK-TNCN (XML/PDF) khớp với tổng thuế khấu trừ trên bảng lương."
  printf '%s\n' "3. [ ] Danh sách người phụ thuộc hợp lệ và bản cam kết 08/CK-TNCN đã kiểm tra điều kiện."
  printf '%s\n' "4. [ ] Chứng từ nộp NSNN tiểu mục 1001 và chứng từ khấu trừ thuế TNCN điện tử đã cấp."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac

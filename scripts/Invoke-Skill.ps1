<#
.SYNOPSIS
PowerShell runner for standalone skill repository tax-pit-payroll-05kk-2026.
#>
[CmdletBinding()]
param(
    [ValidateSet('Info', 'Checklist', 'Template', 'Validate', 'InstallLocal', 'Playbook')]
    [string]$Mode = 'Info',
    [string]$Path = '',
    [string]$TargetDir = '.agents/skills/tax-pit-payroll-05kk-2026'
)

$ErrorActionPreference = 'Stop'
$SkillId = '040'
$SkillSlug = 'tax-pit-payroll-05kk-2026'
$RepoUrl = 'https://github.com/vbc-official/tax-pit-payroll-05kk-2026.git'

$RequiredInputs = @(
    @{ Field = 'Bảng lương & phụ cấp chi trả'; Detail = 'Tổng thu nhập chi trả thực tế trong kỳ, tách riêng các khoản miễn thuế (ăn ca, điện thoại, trang phục theo định mức).' },
    @{ Field = 'Danh sách người phụ thuộc'; Detail = 'Số lượng người phụ thuộc đã đăng ký thành công mã số thuế/định danh và thời gian bắt đầu/kết thúc giảm trừ.' },
    @{ Field = 'Bảo hiểm bắt buộc'; Detail = 'Phần BHXH, BHYT, BHTN người lao động phải đóng (10,5% trên lương đóng bảo hiểm).' },
    @{ Field = 'Hồ sơ lao động vãng lai'; Detail = 'Danh sách cá nhân không ký HĐLĐ hoặc HĐLĐ < 3 tháng có tổng mức chi trả >= 2 triệu đồng/lần và bản cam kết 08/CK-TNCN (nếu có).' }
)
$Checklist = @(
    'Bảng tính lương và khấu trừ thuế TNCN chi tiết từng nhân viên (áp dụng 15,5tr/6,2tr và biểu 5 bậc).',
    'Tờ khai 05/KK-TNCN (XML/PDF) khớp với tổng thuế khấu trừ trên bảng lương.',
    'Danh sách người phụ thuộc hợp lệ và bản cam kết 08/CK-TNCN đã kiểm tra điều kiện.',
    'Chứng từ nộp NSNN tiểu mục 1001 và chứng từ khấu trừ thuế TNCN điện tử đã cấp.'
)

$WorkflowSteps = @(
    @{ Step = 'Xác định Thu nhập chịu thuế và các khoản miễn thuế'; Actions = @('Tổng hợp thu nhập thực trả trong tháng (lương chính, thưởng, hoa hồng, phụ cấp).', 'Loại trừ các khoản không tính vào thu nhập chịu thuế TNCN: phụ cấp ăn trưa/giữa ca, phụ cấp điện thoại, công tác phí, trang phục trong định mức quy định.') },
    @{ Step = 'Tính các khoản giảm trừ gia cảnh 2026 và bảo hiểm'; Actions = @('Áp dụng giảm trừ bản thân: 15.500.000 đồng/tháng.', 'Áp dụng giảm trừ người phụ thuộc: 6.200.000 đồng/người/tháng (chỉ tính cho người phụ thuộc đã đăng ký hợp lệ), cộng các khoản BHXH/BHYT/BHTN 10,5% và đóng góp từ thiện hợp lệ.') },
    @{ Step = 'Tính thuế TNCN theo biểu 5 bậc hoặc khấu trừ 10%'; Actions = @('Với HĐLĐ >= 3 tháng (cá nhân cư trú): Thu nhập tính thuế = Thu nhập chịu thuế - Tổng các khoản giảm trừ; áp dụng biểu thuế lũy tiến 5 bậc.', 'Với HĐLĐ < 3 tháng hoặc không ký HĐLĐ chi trả >= 2.000.000 đồng/lần: khấu trừ 10% (trừ khi cá nhân có cam kết 08/CK-TNCN đủ điều kiện và đã có MST).') },
    @{ Step = 'Lập Tờ khai Mẫu 05/KK-TNCN theo kỳ tháng hoặc quý'; Actions = @('Tổng hợp số lượng lao động, tổng thu nhập chịu thuế và tổng số thuế đã khấu trừ vào các chỉ tiêu [16] đến [33] trên Mẫu 05/KK-TNCN.', 'Lưu ý: Nếu trong tháng/quý KHÔNG phát sinh khấu trừ thuế TNCN của bất kỳ cá nhân nào thì không phải nộp tờ khai 05/KK-TNCN kỳ đó.') },
    @{ Step = 'Nộp tiền thuế và cấp chứng từ khấu trừ điện tử'; Actions = @('Nộp tiền thuế TNCN vào NSNN (tiểu mục 1001) đúng hạn ngày 20 tháng sau (khai tháng) hoặc ngày cuối tháng đầu quý sau (khai quý).', 'Phát hành Chứng từ khấu trừ thuế TNCN điện tử cho các cá nhân vãng lai bị khấu trừ 10% hoặc người lao động nghỉ việc có yêu cầu.') }
)
$Rules = @(
    'Thu nhập tính thuế = Thu nhập chịu thuế - (15.500.000 + 6.200.000 x Số NPT + Bảo hiểm bắt buộc 10,5% + Quỹ hưu trí tự nguyện/Từ thiện hợp lệ).',
    'Cá nhân cư trú không ký HĐLĐ hoặc HĐLĐ < 3 tháng: Khấu trừ 10% cho mỗi lần chi trả >= 2.000.000 đồng.',
    'Cá nhân không cư trú tại Việt Nam: Khấu trừ thuế suất toàn phần 20% trên thu nhập phát sinh tại Việt Nam.'
)

switch ($Mode) {
    'Info' {
        [PSCustomObject]@{
            Id = $SkillId
            Slug = $SkillSlug
            Title = 'Tính khấu trừ Thuế TNCN biểu 5 bậc (15,5tr/6,2tr) và lập 05/KK-TNCN'
            Category = 'Thuế & Kế toán Doanh nghiệp 2026'
            RequiredInputs = $RequiredInputs.Count
            ChecklistItems = $Checklist.Count
            CloneCommand = "git clone $RepoUrl $TargetDir"
        } | Format-List
    }
    'Checklist' {
        for ($i = 0; $i -lt $Checklist.Count; $i++) {
            Write-Output ("{0}. [ ] {1}" -f ($i + 1), $Checklist[$i])
        }
    }
    'Playbook' {
        Write-Output "Playbook for $SkillSlug ($SkillId)"
        for ($i = 0; $i -lt $WorkflowSteps.Count; $i++) {
            Write-Output ("{0}. {1}" -f ($i + 1), $WorkflowSteps[$i].Step)
            foreach ($act in $WorkflowSteps[$i].Actions) { Write-Output "   - $act" }
        }
        Write-Output "Rules:"
        foreach ($r in $Rules) { Write-Output "  * $r" }
    }
    'Template' {
        $outPath = if ($Path) { $Path } else { "$SkillSlug-input.json" }
        $tpl = [ordered]@{}
        foreach ($item in $RequiredInputs) { $tpl[$item.Field] = '' }
        $tpl | ConvertTo-Json -Depth 4 | Set-Content -Path $outPath -Encoding UTF8
        Write-Output "Created template at $outPath"
    }
    'Validate' {
        if (-not $Path -or -not (Test-Path $Path)) { throw "Provide an existing JSON file via -Path." }
        $payload = Get-Content -Path $Path -Raw -Encoding UTF8 | ConvertFrom-Json
        $missing = @()
        $present = @()
        foreach ($item in $RequiredInputs) {
            $f = $item.Field
            $val = $payload.$f
            if ($null -eq $val -or [string]::IsNullOrWhiteSpace([string]$val)) { $missing += $f } else { $present += $f }
        }
        [PSCustomObject]@{ Skill = $SkillSlug; Ready = ($missing.Count -eq 0); Present = $present; Missing = $missing } | ConvertTo-Json -Depth 4
        if ($missing.Count -gt 0) { exit 2 }
    }
    'InstallLocal' {
        git clone $RepoUrl $TargetDir
    }
}

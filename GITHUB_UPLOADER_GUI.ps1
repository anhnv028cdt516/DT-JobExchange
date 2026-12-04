# DT-JobExchange - GitHub Uploader GUI
# Credentials are NOT collected or stored here. Authentication is delegated to
# Git Credential Manager / GitHub CLI browser sign-in.

Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing
[System.Windows.Forms.Application]::EnableVisualStyles()

$root = [System.IO.Path]::GetFullPath($PSScriptRoot)
$logFile = Join-Path $root "github-upload.log"

$form = New-Object System.Windows.Forms.Form
$form.Text = "DT-JobExchange | GitHub Uploader"
$form.Size = New-Object System.Drawing.Size(790, 690)
$form.MinimumSize = New-Object System.Drawing.Size(790, 690)
$form.StartPosition = "CenterScreen"
$form.Font = New-Object System.Drawing.Font("Segoe UI", 9)
$form.BackColor = [System.Drawing.Color]::FromArgb(245,247,250)

function Add-Label($text, $x, $y, $w=150) {
    $c = New-Object System.Windows.Forms.Label
    $c.Text = $text; $c.Location = New-Object System.Drawing.Point($x,$y)
    $c.Size = New-Object System.Drawing.Size($w,24)
    $c.ForeColor = [System.Drawing.Color]::FromArgb(40,50,65)
    $form.Controls.Add($c); return $c
}
function Add-TextBox($value, $x, $y, $w=500) {
    $c = New-Object System.Windows.Forms.TextBox
    $c.Text = $value; $c.Location = New-Object System.Drawing.Point($x,$y)
    $c.Size = New-Object System.Drawing.Size($w,26)
    $form.Controls.Add($c); return $c
}
function Add-Button($text, $x, $y, $w=150) {
    $c = New-Object System.Windows.Forms.Button
    $c.Text = $text; $c.Location = New-Object System.Drawing.Point($x,$y)
    $c.Size = New-Object System.Drawing.Size($w,34)
    $c.FlatStyle = "Flat"
    $c.BackColor = [System.Drawing.Color]::FromArgb(30,110,70)
    $c.ForeColor = [System.Drawing.Color]::White
    $form.Controls.Add($c); return $c
}
function Log($message) {
    $line = "[{0}] {1}" -f (Get-Date -Format "yyyy-MM-dd HH:mm:ss"), $message
    $txtLog.AppendText($line + [Environment]::NewLine)
    Add-Content -LiteralPath $logFile -Value $line -Encoding UTF8
}
function Run-Git([string]$exe, [string[]]$arguments, [string]$workingDir=$root) {
    Log ("> " + $exe + " " + ($arguments -join " "))
    $output = & $exe @arguments 2>&1
    $code = $LASTEXITCODE
    foreach ($line in $output) { Log ([string]$line) }
    if ($code -ne 0) { throw "$exe thất bại (mã $code). Xem nhật ký ở cuối cửa sổ." }
}
function Find-Git {
    $g = Get-Command git.exe -ErrorAction SilentlyContinue
    if (-not $g) { $g = Get-Command git -ErrorAction SilentlyContinue }
    if (-not $g) { throw "Chưa cài Git for Windows. Hãy cài Git rồi mở lại công cụ." }
    return $g.Source
}

Add-Label "DT-JobExchange" 24 18 350
$heading = $form.Controls | Where-Object { $_ -is [System.Windows.Forms.Label] } | Select-Object -Last 1
$heading.Font = New-Object System.Drawing.Font("Segoe UI",16,[System.Drawing.FontStyle]::Bold)
Add-Label "Thư mục dự án:" 24 65 145
$pathBox = Add-TextBox $root 175 62 560
$pathBox.ReadOnly = $true

Add-Label "GitHub repository URL:" 24 105 145
$urlBox = Add-TextBox "https://github.com/anhnv028cdt516/DT-JobExchange.git" 175 102 560
Add-Label "Nhánh (branch):" 24 145 145
$branchBox = Add-TextBox "main" 175 142 220
Add-Label "Tên người dùng GitHub (tham khảo):" 24 185 145
$userBox = Add-TextBox "anhnv028cdt516" 175 182 220
Add-Label "Nội dung commit:" 24 225 145
$msgBox = Add-TextBox ("Cap nhat DT-JobExchange " + (Get-Date -Format "yyyy-MM-dd HH:mm")) 175 222 560

$info = New-Object System.Windows.Forms.Label
$info.Text = "Bảo mật: Không nhập mật khẩu/token tại đây. GitHub sẽ xác thực qua trình duyệt hoặc Git Credential Manager."
$info.Location = New-Object System.Drawing.Point(24,265)
$info.Size = New-Object System.Drawing.Size(710,42)
$info.ForeColor = [System.Drawing.Color]::FromArgb(150,75,20)
$form.Controls.Add($info)

$btnAuth = Add-Button "Đăng nhập GitHub" 24 315 170
$btnCheck = Add-Button "Kiểm tra Git" 205 315 130
$btnPush = Add-Button "CẬP NHẬT / PUSH" 346 315 190
$btnOpen = Add-Button "Mở repository" 547 315 150
$btnOpen.BackColor = [System.Drawing.Color]::FromArgb(65,85,115)

$txtLog = New-Object System.Windows.Forms.TextBox
$txtLog.Multiline = $true; $txtLog.ReadOnly = $true; $txtLog.ScrollBars = "Vertical"
$txtLog.Location = New-Object System.Drawing.Point(24,365)
$txtLog.Size = New-Object System.Drawing.Size(710,245)
$txtLog.Font = New-Object System.Drawing.Font("Consolas",9)
$form.Controls.Add($txtLog)

$note = New-Object System.Windows.Forms.Label
$note.Text = "Quy trình: kiểm tra Git → thiết lập remote → add/commit → fetch và hợp nhất commit GitHub → push. Không tải .env, node_modules, uploads hoặc dữ liệu riêng nếu .gitignore đã cấu hình đúng."
$note.Location = New-Object System.Drawing.Point(24,620)
$note.Size = New-Object System.Drawing.Size(710,35)
$note.ForeColor = [System.Drawing.Color]::DimGray
$form.Controls.Add($note)

$btnCheck.Add_Click({
    try {
        $git = Find-Git
        Run-Git $git @("--version")
        Run-Git $git @("-C",$root,"status","--short")
        Log "Kiểm tra Git hoàn tất."
    } catch { Log ("LỖI: " + $_.Exception.Message); [System.Windows.Forms.MessageBox]::Show($_.Exception.Message,"Kiểm tra Git") }
})

$btnAuth.Add_Click({
    try {
        $gh = Get-Command gh.exe -ErrorAction SilentlyContinue
        if (-not $gh) { $gh = Get-Command gh -ErrorAction SilentlyContinue }
        if ($gh) {
            Log "Mở quy trình đăng nhập GitHub bằng trình duyệt..."
            $proc = Start-Process -FilePath $gh.Source -ArgumentList @("auth","login","--hostname","github.com","--git-protocol","https","--web") -Wait -PassThru -NoNewWindow
            if ($proc.ExitCode -eq 0) { Log "Lệnh đăng nhập GitHub hoàn tất. Có thể kiểm tra bằng nút Kiểm tra Git." }
            else { Log "Đăng nhập chưa hoàn tất. Hãy đọc hướng dẫn trên cửa sổ terminal/trình duyệt." }
        } else {
            [System.Windows.Forms.MessageBox]::Show(
              "Máy chưa tìm thấy GitHub CLI (gh). Bạn vẫn có thể nhấn CẬP NHẬT / PUSH: Git Credential Manager của Git for Windows có thể mở trình duyệt để xác thực.`r`n`r`nNếu chưa cài Git for Windows, tải tại https://git-scm.com/download/win",
              "Đăng nhập GitHub")
            Start-Process "https://git-scm.com/download/win"
        }
    } catch { Log ("LỖI đăng nhập: " + $_.Exception.Message) }
})

$btnOpen.Add_Click({
    $u = $urlBox.Text.Trim() -replace '\.git$',''
    if ($u -match '^https://github\.com/[^/]+/[^/]+$') { Start-Process $u }
    else { [System.Windows.Forms.MessageBox]::Show("URL repository không hợp lệ.","Kiểm tra URL") }
})

$btnPush.Add_Click({
    try {
        $git = Find-Git
        $url = $urlBox.Text.Trim()
        $branch = $branchBox.Text.Trim()
        $msg = $msgBox.Text.Trim()
        if ($url -notmatch '^https://github\.com/[^/]+/[^/]+(\.git)?$') { throw "URL phải có dạng https://github.com/username/repository.git" }
        if ([string]::IsNullOrWhiteSpace($branch)) { throw "Bạn chưa nhập tên branch." }
        if ([string]::IsNullOrWhiteSpace($msg)) { throw "Bạn chưa nhập nội dung commit." }
        if (-not (Test-Path (Join-Path $root "package.json"))) { throw "Không tìm thấy package.json trong thư mục dự án. Hãy chạy BAT trong thư mục gốc dự án." }

        $confirm = [System.Windows.Forms.MessageBox]::Show(
          "Sẽ tải các thay đổi trong thư mục:`r`n$root`r`n`r`nLên repository:`r`n$url`r`nBranch: $branch`r`n`r`nTiếp tục?",
          "Xác nhận cập nhật GitHub","YesNo","Question")
        if ($confirm -ne "Yes") { return }

        $btnPush.Enabled = $false
        Run-Git $git @("-C",$root,"init")
        Run-Git $git @("-C",$root,"branch","-M",$branch)
        $remote = & $git -C $root remote get-url origin 2>$null
        if ($LASTEXITCODE -eq 0 -and $remote) {
            Run-Git $git @("-C",$root,"remote","set-url","origin",$url)
        } else {
            Run-Git $git @("-C",$root,"remote","add","origin",$url)
        }
        Run-Git $git @("-C",$root,"add","-A")
        & $git -C $root diff --cached --quiet
        if ($LASTEXITCODE -ne 0) {
            Run-Git $git @("-C",$root,"commit","-m",$msg)
        } else {
            Log "Không có thay đổi mới để commit."
        }
        # Đồng bộ commit trên GitHub trước khi push để tránh lỗi non-fast-forward.
        Log "Đang kiểm tra và tải lịch sử mới nhất từ GitHub..."
        Run-Git $git @("-C",$root,"fetch","origin")
        $remoteRef = "refs/remotes/origin/$branch"
        & $git -C $root show-ref --verify --quiet $remoteRef
        if ($LASTEXITCODE -eq 0) {
            Log "Phát hiện branch origin/$branch. Đang hợp nhất thay đổi từ GitHub vào máy..."
            # --allow-unrelated-histories xử lý trường hợp repo GitHub đã có README
            # nhưng thư mục dự án trên máy được khởi tạo thành lịch sử Git riêng.
            Run-Git $git @("-C",$root,"-c","core.editor=true","merge","--no-edit","--allow-unrelated-histories","origin/$branch")
        } else {
            Log "GitHub chưa có branch origin/$branch. Sẽ tạo branch khi push."
        }
        Run-Git $git @("-C",$root,"push","-u","origin",$branch)
        Log "HOÀN TẤT: Push thành công."
        [System.Windows.Forms.MessageBox]::Show("Đã push thành công lên GitHub.","Thành công")
    } catch {
        Log ("LỖI: " + $_.Exception.Message)
        [System.Windows.Forms.MessageBox]::Show(
          $_.Exception.Message + "`r`n`r`nNếu gặp lỗi 403: Git đang dùng tài khoản GitHub khác hoặc tài khoản đó chưa có quyền ghi. Hãy xóa credential github.com cũ trong Windows Credential Manager, sau đó push lại và đăng nhập đúng tài khoản có quyền.",
          "Không thể cập nhật")
    } finally { $btnPush.Enabled = $true }
})

Log "Công cụ sẵn sàng. Chọn Kiểm tra Git hoặc CẬP NHẬT / PUSH."
[void]$form.ShowDialog()

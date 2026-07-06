Add-Type -AssemblyName System.Windows.Forms
Add-Type -AssemblyName System.Drawing

$form = New-Object System.Windows.Forms.Form
$form.Text = "WIN11 OPTIMIZER - PRO MAX"
$form.Size = New-Object System.Drawing.Size(500,350)
$form.StartPosition = "CenterScreen"
$form.BackColor = "Black"

$label = New-Object System.Windows.Forms.Label
$label.Text = "WIN11 OPTIMIZER - PRO MAX"
$label.ForeColor = "Lime"
$label.Font = New-Object System.Drawing.Font("Consolas",14,[System.Drawing.FontStyle]::Bold)
$label.AutoSize = $true
$label.Location = New-Object System.Drawing.Point(80,20)
$form.Controls.Add($label)

$logPath = Join-Path $PSScriptRoot "logs"
if (!(Test-Path $logPath)) { New-Item -Path $logPath -ItemType Directory | Out-Null }

function Write-Log($msg) {
    $file = Join-Path $logPath ("log_" + (Get-Date -Format "yyyy-MM-dd") + ".txt")
    "[" + (Get-Date -Format "HH:mm:ss") + "] " + $msg | Out-File -FilePath $file -Append -Encoding utf8
}

function New-Button($text,$x,$y,$script) {
    $btn = New-Object System.Windows.Forms.Button
    $btn.Text = $text
    $btn.Size = New-Object System.Drawing.Size(180,35)
    $btn.Location = New-Object System.Drawing.Point($x,$y)
    $btn.BackColor = "Gray"
    $btn.ForeColor = "White"
    $btn.Add_Click({
        Write-Log "Execution: $script"
        Start-Process powershell -ArgumentList "-ExecutionPolicy Bypass -File `"$PSScriptRoot\$script`"" -Verb RunAs
    })
    $form.Controls.Add($btn)
}

New-Button "Optimisation SSD"          40  80  "SSD.ps1"
New-Button "Optimisation HDD"          260 80  "HDD.ps1"
New-Button "Extreme"                   40  130 "Extreme.ps1"
New-Button "UltraExtreme"              260 130 "UltraExtreme.ps1"
New-Button "Restore"                   40  180 "Restore.ps1"
New-Button "AutoDetect"                260 180 "AutoDetect.ps1"

$quit = New-Object System.Windows.Forms.Button
$quit.Text = "Quitter"
$quit.Size = New-Object System.Drawing.Size(180,35)
$quit.Location = New-Object System.Drawing.Point(160,240)
$quit.BackColor = "DarkRed"
$quit.ForeColor = "White"
$quit.Add_Click({ $form.Close() })
$form.Controls.Add($quit)

[System.Windows.Forms.Application]::Run($form)

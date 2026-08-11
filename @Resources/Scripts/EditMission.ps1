param(
    [Parameter(Mandatory = $true)]
    [string]$DataFile
)

# ============================================================
# THALESHUD // MISSION EDITOR
# ============================================================

$process = Start-Process `
    -FilePath "notepad.exe" `
    -ArgumentList "`"$DataFile`"" `
    -PassThru

$process.WaitForExit()

Start-Process `
    -FilePath "$env:ProgramFiles\Rainmeter\Rainmeter.exe" `
    -ArgumentList '!Refresh "ThalesHUD\Mission"'
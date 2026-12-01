param(
    [Parameter(Mandatory = $true)]
    [string]$DataFile,

    # Passados pelo skin (#PROGRAMPATH# e #CURRENTCONFIG#), para nao
    # depender do local de instalacao do Rainmeter nem do nome da pasta.
    [string]$RainmeterExe = "$env:ProgramFiles\Rainmeter\Rainmeter.exe",
    [string]$Config = "ThalesHUD\Mission"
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
    -FilePath $RainmeterExe `
    -ArgumentList "!Refresh `"$Config`""

# External IPs to scan
$IPs = @(
    "<IP ADDRESSES>
)

# Timestamp for output files
$DateStamp = Get-Date -Format "yyyy-MM-dd"

# Output folder
$OutputFolder = "C:\Security\NmapScans\$DateStamp"

# Create folder if it doesn't exist
New-Item -ItemType Directory -Path $OutputFolder -Force | Out-Null


foreach ($IP in $IPs) {

    Write-Host "Scanning $IP..." -ForegroundColor Cyan

    $SafeIP = $IP -replace '/', '_'

    $TxtOutput = Join-Path $OutputFolder "$($SafeIP)_scan.txt"
    $XmlOutput = Join-Path $OutputFolder "$($SafeIP)_scan.xml"


    nmap -v -Pn -sS -sV -O `
        -oN $TxtOutput `
        -oX $XmlOutput `
        $IP
}

Write-Host ""
Write-Host "Scanning complete." -ForegroundColor Green
Write-Host "Results saved to: $OutputFolder"

# Create ZIP archive for audit retention
$ZipFile = "$OutputFolder.zip"

Compress-Archive `
    -Path "$OutputFolder\*" `
    -DestinationPath $ZipFile `
    -Force

Add-Content $LogFile "ZIP Archive Created: $ZipFile"

Write-Host "ZIP Archive Created: $ZipFile" -ForegroundColor Yellow

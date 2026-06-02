# PowerShell script to take bin file made in ImageUSB and convert it to a common raw img image file.
# Send email to pitabreadandroid@gmail.com for help

# *** MUST FIRST EXECUTE:    Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser

# Prompt for the filename
$fileName = Read-Host "Enter the .bin file name"

# Build full path using current directory
$currentDir = (Get-Location).Path
$inputFile = Join-Path $currentDir $fileName

# Verify the file exists
if (-not (Test-Path $inputFile -PathType Leaf)) {
    Write-Error "File not found in current directory: $fileName"
    exit 1
}

# Verify the extension is .bin
if ([System.IO.Path]::GetExtension($inputFile).ToLower() -ne ".bin") {
    Write-Error "Input file must have a .bin extension."
    exit 1
}

# Create output filename
$outputFile = Join-Path $currentDir (
    [System.IO.Path]::GetFileNameWithoutExtension($fileName) + ".img"
)

# Open files
$inputStream = [System.IO.File]::OpenRead($inputFile)
$outputStream = [System.IO.File]::Create($outputFile)

try {
    # Verify size
    if ($inputStream.Length -le 512) {
        throw "File size must be greater than 512 bytes."
    }

    # Skip first 512 bytes
    $inputStream.Seek(512, [System.IO.SeekOrigin]::Begin) | Out-Null

    $totalBytesToCopy = $inputStream.Length - 512
    $bytesCopied = 0

    # 4 MB buffer
    $bufferSize = 4MB
    $buffer = New-Object byte[] $bufferSize

    while (($bytesRead = $inputStream.Read($buffer, 0, $buffer.Length)) -gt 0) {

        $outputStream.Write($buffer, 0, $bytesRead)
        $bytesCopied += $bytesRead

        $percentComplete = [math]::Round(
            ($bytesCopied / $totalBytesToCopy) * 100,
            1
        )

        Write-Progress `
            -Activity "Converting BIN to IMG" `
            -Status "$percentComplete% Complete" `
            -PercentComplete $percentComplete
    }

    Write-Progress `
        -Activity "Converting BIN to IMG" `
        -Completed

    Write-Host ""
    Write-Host "Successfully created: $outputFile"
    Write-Host "Removed the first 512 bytes from the source file."
    Write-Host "Verify the new image file in 7zip, PowerIso or in DiskGenius"
}
finally {
    $inputStream.Close()
    $outputStream.Close()
}

Read-Host "Press Enter to exit"
$vcpkg = "C:\dev\vcpkg\installed\x64-windows\bin"
$dest  = Split-Path -Parent $MyInvocation.MyCommand.Path

$dlls = @(
    "avcodec-62.dll",
    "avformat-62.dll",
    "avutil-60.dll",
    "swscale-9.dll",
    "swresample-6.dll",
    "z.dll"
)

foreach ($dll in $dlls) {
    $src = Join-Path $vcpkg $dll
    if (Test-Path $src) {
        Copy-Item $src $dest -Force
        Write-Host ("Copied " + $dll)
    } else {
        Write-Warning ("Not found: " + $src)
    }
}

Write-Host "Done."

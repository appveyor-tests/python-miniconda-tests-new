function CheckPython($path) {
    if (Test-Path "$path\python.exe") {
        $r = (cmd /c "$path\python.exe" --version 2>&1)
        $r.Exception
        if (-not $r.Exception) {
            cmd /c "$path\python.exe" --version
        }
    } else {
        throw "python.exe is missing in $path";
    }
    
    if (Test-Path "$path\Scripts\pip.exe") {
        (cmd /c "$path\Scripts\pip.exe" --version 2>&1)
    } elseif ($path.contains('26')) {
        Write-Host "pip.exe is missing in $path" -ForegroundColor Red
    } else {
        throw "pip.exe is missing in $path"
    }

    if (Test-Path "$path\Scripts\virtualenv.exe") {
        (cmd /c "$path\Scripts\virtualenv.exe" --version 2>&1)
    } else {
        Write-Host "virtualenv.exe is missing in $path" -ForegroundColor Red
    }
}




CheckPython 'C:\Python310'
CheckPython 'C:\Python310-x64'
CheckPython 'C:\Python311'
CheckPython 'C:\Python311-x64'
CheckPython 'C:\Python312'
CheckPython 'C:\Python312-x64'
CheckPython 'C:\Python313'
CheckPython 'C:\Python313-x64'
CheckPython 'C:\Python314'
CheckPython 'C:\Python314-x64'

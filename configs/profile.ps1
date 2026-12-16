# PowerShell 7 · 把需要的函数合并到 $PROFILE。
function b { Set-Location .. }

function ll {
    $paths = @($args | Where-Object { $_ -notmatch '^-' })
    if ($paths.Count -eq 0) { $args += '.' }
    eza --long --all --header --icons --classify=always --group-directories-first --time-style=long-iso @args
}

function llg {
    $paths = @($args | Where-Object { $_ -notmatch '^-' })
    if ($paths.Count -eq 0) { $args += '.' }
    eza --long --all --header --icons --classify=always --git --group-directories-first --time-style=long-iso @args
}

# 退出 Yazi 后切到最后所在的目录。
function zz {
    $tmp = [System.IO.Path]::GetTempFileName()
    try {
        yazi @args --cwd-file="$tmp"
        $cwd = Get-Content -Raw -LiteralPath $tmp
        if (-not [string]::IsNullOrWhiteSpace($cwd) -and (Test-Path -LiteralPath $cwd -PathType Container)) {
            Set-Location -LiteralPath $cwd
        }
    } finally {
        Remove-Item -LiteralPath $tmp -Force
    }
}

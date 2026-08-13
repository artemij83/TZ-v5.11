# Проверка каталога TZ-V5 из сети GitHub
$ErrorActionPreference = 'Stop'
$repo = 'https://github.com/artemij83/TZ-V5/raw/refs/heads/main'
$tmp  = Join-Path $env:TEMP 'TZ_V5_CHECK'

Write-Host '=================================================='
Write-Host ' ПРОВЕРКА КАТАЛОГА ИЗ СЕТИ GitHub'
Write-Host '=================================================='
Write-Host ''

if (Test-Path $tmp) { Remove-Item $tmp -Recurse -Force }
New-Item -ItemType Directory -Path $tmp | Out-Null

$files = @(
    @{ n='Dekraft_Master_v5.5_FINAL.csv'; sha='c4b8b550ac01ea35e1242288d78e9b5b77442af70afbaea72565dd76a0dcca40'; lines=3477 },
    @{ n='Dekraft_Index_v5.5_FINAL.csv';  sha='79a107e536214b838ddff81964d70f73541c2ae3e17d9b0b1fdcaad801065ba0'; lines=3477 },
    @{ n='ЭКСПЛИКАЦИЯ_полная.csv';        sha=''; lines=429 },
    @{ n='каталог декрафт ексель полный.csv'; sha=''; lines=5195 }
)

$fail = $false

foreach ($f in $files) {
    Write-Host ('Проверяю {0} ...' -f $f.n)
    $url  = '{0}/{1}' -f $repo, $f.n
    $path = Join-Path $tmp $f.n

    try {
        Invoke-WebRequest -Uri $url -OutFile $path -UseBasicParsing | Out-Null
    } catch {
        Write-Host '  [ОШИБКА СКАЧИВАНИЯ]' -ForegroundColor Red
        $fail = $true
        continue
    }

    if ($f.sha -ne '') {
        $hash = (Get-FileHash $path -Algorithm SHA256).Hash.ToLower()
        if ($hash -ne $f.sha) {
            Write-Host ('  [SHA НЕ СОВПАДАЕТ] получено {0}' -f $hash) -ForegroundColor Red
            $fail = $true
            continue
        }
    }

    $count = (Get-Content $path).Count
    if ($count -ne $f.lines) {
        Write-Host ('  [СТРОК НЕ СОВПАДАЕТ] {0} вместо {1}' -f $count, $f.lines) -ForegroundColor Red
        $fail = $true
    } else {
        Write-Host ('  [OK] строк {0}' -f $count) -ForegroundColor Green
    }
}

Remove-Item $tmp -Recurse -Force -ErrorAction SilentlyContinue

Write-Host ''
Write-Host '=================================================='
if ($fail) {
    Write-Host '[ИТОГ] ЕСТЬ ПРОБЛЕМЫ - см. выше' -ForegroundColor Red
} else {
    Write-Host '[ИТОГ] КАТАЛОГ В СЕТИ ЦЕЛОСТЕН' -ForegroundColor Green
}
Write-Host '=================================================='
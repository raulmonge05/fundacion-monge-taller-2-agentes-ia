param(
    [Parameter(Mandatory = $true)]
    [string]$EnvPath,

    [Parameter(Mandatory = $true)]
    [string]$RepoEnvPath
)

$ErrorActionPreference = "Stop"

function Get-ApiKeyFromEnv {
    param([string]$Path)

    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        return $null
    }

    foreach ($line in Get-Content -LiteralPath $Path) {
        if ($line -match '^\s*(?:export\s+)?OPENAI_API_KEY\s*=\s*(.*?)\s*$') {
            $value = $Matches[1].Trim()
            if ($value.Length -ge 2) {
                $firstCharacter = $value.Substring(0, 1)
                $lastCharacter = $value.Substring($value.Length - 1, 1)
                $hasQuotes = (
                    ($firstCharacter -eq '"' -and $lastCharacter -eq '"') -or
                    ($firstCharacter -eq "'" -and $lastCharacter -eq "'")
                )
                if ($hasQuotes) {
                    $value = $value.Substring(1, $value.Length - 2)
                }
            }

            if (-not [string]::IsNullOrWhiteSpace($value)) {
                return $value
            }
        }
    }

    return $null
}

function Save-ApiKeyToEnv {
    param(
        [string]$Path,
        [string]$ApiKey
    )

    $otherLines = @()
    if (Test-Path -LiteralPath $Path -PathType Leaf) {
        $otherLines = @(
            Get-Content -LiteralPath $Path |
                Where-Object { $_ -notmatch '^\s*(?:export\s+)?OPENAI_API_KEY\s*=' }
        )
    }

    $otherLines += "OPENAI_API_KEY=$ApiKey"
    $newLine = [Environment]::NewLine
    $contents = [string]::Join($newLine, $otherLines) + $newLine
    $utf8WithoutBom = New-Object System.Text.UTF8Encoding -ArgumentList $false
    [System.IO.File]::WriteAllText($Path, $contents, $utf8WithoutBom)
}

$apiKey = Get-ApiKeyFromEnv -Path $EnvPath
if (-not [string]::IsNullOrWhiteSpace($apiKey)) {
    Write-Host "La API key ya esta configurada para este taller."
    exit 0
}

$apiKey = Get-ApiKeyFromEnv -Path $RepoEnvPath
if (-not [string]::IsNullOrWhiteSpace($apiKey)) {
    Save-ApiKeyToEnv -Path $EnvPath -ApiKey $apiKey
    Write-Host "Se reutilizo la API key de la raiz y se guardo en el .env del taller."
    exit 0
}

Write-Host "Ingresa tu API key de OpenAI. No se mostrara mientras la escribes."
$secureApiKey = Read-Host "API key" -AsSecureString
if ($secureApiKey.Length -eq 0) {
    Write-Error "No se ingreso una API key."
    exit 1
}

$pointer = [Runtime.InteropServices.Marshal]::SecureStringToBSTR($secureApiKey)
try {
    $apiKey = [Runtime.InteropServices.Marshal]::PtrToStringBSTR($pointer)
}
finally {
    [Runtime.InteropServices.Marshal]::ZeroFreeBSTR($pointer)
}

if ($apiKey -match '[\r\n]') {
    Write-Error "La API key debe estar en una sola linea."
    exit 1
}

Save-ApiKeyToEnv -Path $EnvPath -ApiKey $apiKey
Write-Host "La API key se guardo en el .env del taller."

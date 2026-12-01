# "\Documents\WindowsPowerShell\Microsoft.PowerShell_profile.ps1"

# ===== Aliases =====

function l { Get-ChildItem -Force }
function la { Get-ChildItem -Force -Attributes !Directory }

function grep { Select-String }

function c { clear }

function .. { Set-Location .. }
function ... { Set-Location ../.. }
function .... { Set-Location ../../.. }

# function home { Set-Location $HOME }

#function py { python }
# function pipu { pip install --upgrade pip }
function uv { py -m uv $args }

# Git shortcuts
function gs { git status }
function ga { git add . }
function gc { git commit -m $args }
function gp { git push }
function gl { git log --oneline --graph --decorate -n 20 }

# Open current directory in explorer
function e { explorer . }

# Edit profile quickly
function rc { code $PROFILE }

# Reload profile
function r { . $PROFILE }

# SCP
$ServerIp = "172.24.26.54"

# profile
function prompt {
    # Get current path relative to home
    $homeRelative = $PWD.Path.Replace($HOME, '~')

    # Set green color for the path
    Write-Host "$homeRelative" -NoNewline -ForegroundColor Green
    Write-Host " $" -NoNewline
    return " "
}

function px {
    & "C:\Users\3286994\AppData\Roaming\proxy_script_files\t.vbs"
}

# CMD where command alias

function wh { (Get-Command $args[0]).Source }

function xx { exit }
function c { cls }

# touch for new file
Set-Alias touch New-Item

function sh { shutdown /h }

# give ip addrs
function ip {
    ipconfig | findstr /C:"IPv4" /C:"Default Gateway"
}

function hi {
    echo "Hello🤗"
}

# make new dir and cd into it.
function mk {
    param(
        [Parameter(Mandatory=$true)]
        [string]$path
    )

    # Create the directory (like mkdir -p)
    if (-not (Test-Path $path)) {
        New-Item -ItemType Directory -Path $path -Force | Out-Null
    }

    # cd into it
    Set-Location $path
}


function rm {
    param(
        [Parameter(ValueFromRemainingArguments = $true)]
        [string[]]$Path
    )

    Add-Type -AssemblyName Microsoft.VisualBasic

    foreach ($arg in $Path) {
        Get-Item -LiteralPath $arg -ErrorAction SilentlyContinue |
            ForEach-Object {
                if ($_.PSIsContainer) {
                    [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteDirectory(
                        $_.FullName,
                        'OnlyErrorDialogs',
                        'SendToRecycleBin'
                    )
                }
                else {
                    [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
                        $_.FullName,
                        'OnlyErrorDialogs',
                        'SendToRecycleBin'
                    )
                }
            }

        Get-Item $arg -ErrorAction SilentlyContinue |
            Where-Object FullName -ne $arg |
            ForEach-Object {
                if ($_.PSIsContainer) {
                    [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteDirectory(
                        $_.FullName,
                        'OnlyErrorDialogs',
                        'SendToRecycleBin'
                    )
                }
                else {
                    [Microsoft.VisualBasic.FileIO.FileSystem]::DeleteFile(
                        $_.FullName,
                        'OnlyErrorDialogs',
                        'SendToRecycleBin'
                    )
                }

            }
    }
}

cls

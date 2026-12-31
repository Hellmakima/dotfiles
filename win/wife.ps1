param (
    [switch]$q,
    [switch]$w
)

netsh wlan connect name="alcohol" 1>tmp

# Wait for connection
# Start-Sleep -Seconds 2

$ServerIp = ""

# Get default gateway
# $ServerIp = (Get-NetIPConfiguration |
#     Where-Object { $_.IPv4DefaultGateway } |
#     Select-Object -First 1).IPv4DefaultGateway.NextHop

if ($w) {
    $ServerIp = "192.168.29.134"
} else {
    $ServerIp = py -c @'
from subprocess import  run
a = run('ipconfig', capture_output=True).stdout.decode('utf-8').split('\r\n')
i = a.index('Wireless LAN adapter Wi-Fi 2:')
if len(a) > i+5 and a[i+5].startswith('   Default Gateway'):
    print(f'{a[i+5].split(': ')[1]}')
'@
}

# $ServerIp = py -c @'
# import subprocess, re

# a = subprocess.run(
#     'ipconfig',
#     capture_output=True,
#     text=True
# ).stdout

# section = a.split('Wireless LAN adapter Wi-Fi 2:', 1)

# if len(section) > 1:
#     m = re.search(r'Default Gateway[^:\r\n]*:\s*([0-9.]+)', section[1])
#     if m:
#         print(m.group(1))
# '@

if (-not $ServerIp) {
    Write-Host "No gateway found."
    exit 1
}

Write-Host "$ServerIp"

$sshFlags = @(
    "-p", "8022"
    "-L", "8000:127.0.0.1:8000"
    "-D", "1080"
    "-o", "StrictHostKeyChecking=accept-new"
)

if (-not $q) {
    $sshFlags = @("-q") + $sshFlags
}

ssh @sshFlags $ServerIp

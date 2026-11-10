# uscp

Small `scp` wrapper, since `rsync` is not preinstalled on the phone.

Copies over ssh to `hell@<gateway>:8022` and skips junk directories on both
sides, so a repo moves without `.venv`, `__pycache__`, `.ruff_cache`, `.git`
or `*.pyc`.

## Install

```bash
uv tool install --force ~/dots/uv_tools/transfer
```

## Usage

```bash
uscp give <local> <remote> [ip]   # upload
uscp take <remote> <local> [ip]   # download
```

`give` walks `<local>` and recreates the tree under `<remote>`.
`take` lists `<remote>` over ssh (dir or single file) and pulls each file into
`<local>`.

Common flags:

| Flag | Effect |
| --- | --- |
| `-w` | hard-set the remote IP to `192.168.29.134` |
| `-z`, `--zoxide` | resolve `<remote>` with zoxide first (last `/` starts the file name) |
| `-g`, `--git` | include `.git` instead of pruning it |

Examples:

```bash
uscp give ~/dots/uv_tools/transfer transfer -w
uscp take ~/code/api src -z
uscp take /etc/hostname ./hostname.bak 192.168.29.134
```

## Gateway resolution

The remote IP is `-w` > positional `ip` > detected gateway.

Detection tries `powershell.exe`, `powershell`, `pwsh` (Windows/WSL) with:

```powershell
(Get-NetIPConfiguration | Where-Object {$_.IPv4DefaultGateway}).IPv4DefaultGateway.NextHop
```

then falls back to `ip route show default` on Linux.

Windows can report one gateway per interface. Only the first valid IPv4 address
is used; the rest are dropped. Otherwise ssh fails with
`hostname contains invalid characters` because the extra values are newlines.
Pass the IP explicitly if detection picks the wrong interface.

## TODO
- add a --dry-run flag to see what will run
- add better error handling
- rethink the tool to use the real scp command and be minimally invasive instead of the direction that we're heading right now.

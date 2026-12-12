# Links every skill in this repo into ~/.claude/skills as a directory junction,
# so the repo stays the only copy: edit a skill here and every Claude Code session sees the change.
# Safe to rerun. Never deletes a real folder: an existing non-link folder with the same name is skipped.

$repo = $PSScriptRoot
$dest = Join-Path $HOME ".claude\skills"
New-Item -ItemType Directory -Force -Path $dest | Out-Null

Get-ChildItem -Path $repo -Directory | Where-Object { Test-Path (Join-Path $_.FullName "SKILL.md") } | ForEach-Object {
    $name = $_.Name
    $link = Join-Path $dest $name
    $item = Get-Item -LiteralPath $link -Force -ErrorAction SilentlyContinue
    if ($item) {
        if (-not $item.LinkType) {
            Write-Warning "$name exists in $dest as a real folder; skipped (move it away to link this one)."
            return
        }
        if ($item.Target -eq $_.FullName) { Write-Output "ok      $name"; return }
        # Removes the link only, never the folder it points to.
        [System.IO.Directory]::Delete($link)
    }
    New-Item -ItemType Junction -Path $link -Target $_.FullName | Out-Null
    Write-Output "linked  $name"
}

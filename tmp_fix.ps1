$path = 'src/Kernel/Ops/DirectRoundOffset.cs'
$lines = [System.IO.File]::ReadAllLines($path, [System.Text.Encoding]::UTF8)
# Line 357 is index 356 (0-based)
$old = '                    maxDist = Math.Max(maxDist, Math.Abs(Vector3d.Dot(best - p, n)));'
$lines[356] = $old.Replace('Math.Abs(Vector3d.Dot(best - p, n))', 'Math.Abs(Vector3d.Dot(best - p, n) - di)') + ' // distance to offset surface'
[System.IO.File]::WriteAllLines($path, $lines, [System.Text.Encoding]::UTF8)
Write-Host "Done: wrote $($lines.Count) lines"

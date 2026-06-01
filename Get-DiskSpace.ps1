#Requires -Version 5.1

# Retrieves disk space info for all local partitions and displays a formatted table
[CmdletBinding()]
param()

try {
    $drives = Get-PSDrive -PSProvider FileSystem -ErrorAction Stop |
        Where-Object { $_.Root -match '^[A-Z]:\\$' }

    if (-not $drives) {
        Write-Warning "No local drives found."
        exit 0
    }

    $result = foreach ($drive in $drives) {
        $totalGB = [math]::Round(($drive.Used + $drive.Free) / 1GB, 2)
        $usedGB  = [math]::Round($drive.Used / 1GB, 2)
        $freeGB  = [math]::Round($drive.Free / 1GB, 2)
        $pct     = if ($totalGB -gt 0) {
            [math]::Round(($usedGB / $totalGB) * 100, 1)
        } else { 0 }

        [PSCustomObject]@{
            Drive       = $drive.Root
            'Total (GB)'= $totalGB
            'Used (GB)' = $usedGB
            'Free (GB)' = $freeGB
            'Usage %'   = "$pct %"
        }
    }

    $result | Format-Table -AutoSize
}
catch {
    Write-Error "Failed to retrieve disk information: $_"
    exit 1
}

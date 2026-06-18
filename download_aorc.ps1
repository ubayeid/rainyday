$outDir = 'C:\Users\VectoreCore\OneDrive - University of Iowa\Documents\Coding\RainyDay\input\precipitation_files'
$log = 'C:\Users\VectoreCore\OneDrive - University of Iowa\Documents\Coding\RainyDay\download.log'
$i = 0; $total = (Get-Content 'C:\Users\VectoreCore\OneDrive - University of Iowa\Documents\Coding\RainyDay\download_madison_2002_2021.txt').Count
foreach ($url in Get-Content 'C:\Users\VectoreCore\OneDrive - University of Iowa\Documents\Coding\RainyDay\download_madison_2002_2021.txt') {
  $name = Split-Path $url -Leaf
  $dest = Join-Path $outDir $name
  if (Test-Path $dest) { $i++; continue }
  try {
    Invoke-WebRequest -Uri $url -OutFile $dest -UseBasicParsing
    $i++
    if ($i % 50 -eq 0) { Add-Content $log "$(Get-Date -Format o) Downloaded $i / $total" }
  } catch {
    Add-Content $log "$(Get-Date -Format o) FAILED $url : $_"
  }
}
Add-Content $log "$(Get-Date -Format o) DONE $i / $total"

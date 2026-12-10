param(
  [string]$ClipsDir = "assets\clips",
  [string]$OutDir = ".hyperframes\qa_clips"
)

New-Item -ItemType Directory -Force $OutDir | Out-Null
$clips = Get-ChildItem -Path $ClipsDir -Filter "*.mp4" | Sort-Object Name

if (-not $clips) {
  Write-Error "No .mp4 files found in $ClipsDir"
  exit 1
}

foreach ($c in $clips) {
  $base = $c.BaseName
  $dur = (ffprobe -v error -show_entries format=duration -of default=nw=1:nk=1 $c.FullName).Trim()
  if (-not $dur -or [double]$dur -le 0) { $dur = "5" }
  Write-Output "=== $base (duration=${dur}s) ==="
  ffprobe -v error -show_entries stream=codec_type,codec_name,width,height,r_frame_rate -of compact $c.FullName
  ffmpeg -i $c.FullName -af volumedetect -f null - 2>&1 | Select-String "mean_volume|max_volume"
  ffmpeg -y -v error -i $c.FullName -vf "fps=12/$dur,scale=270:480,tile=4x3" "$OutDir\${base}_12frames.jpg"
  Write-Output "Saved 12-frame strip: $OutDir\${base}_12frames.jpg"
}

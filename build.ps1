# Monta o index.html juntando o modelo (app.html) com a lista de músicas (musicas.csv).
# Uso: powershell -ExecutionPolicy Bypass -File build.ps1
$dir = $PSScriptRoot
$utf8 = New-Object Text.UTF8Encoding $false
$data = Import-Csv (Join-Path $dir 'musicas.csv') -Encoding UTF8
function ConvertTo-JsString($s) { return ($s.Trim() -replace '\\', '\\' -replace '"', '\"' -replace '</', '<\/') }
$sb = New-Object Text.StringBuilder
[void]$sb.Append('window.MUSICAS=[')
$first = $true
foreach ($r in $data) {
  if (-not $first) { [void]$sb.Append(',') }
  $first = $false
  [void]$sb.Append('["' + (ConvertTo-JsString $r.interprete) + '","' + (ConvertTo-JsString $r.codigo) + '","' + (ConvertTo-JsString $r.titulo) + '","' + $(if ($r.secao -eq 'nacional') { 'n' } else { 'i' }) + '"]')
}
[void]$sb.Append('];')
$html = [IO.File]::ReadAllText((Join-Path $dir 'app.html'), [Text.Encoding]::UTF8)
$html = $html.Replace('<script src="musicas.js"></script>', '<script>' + $sb.ToString() + '</script>')
$gato = [Convert]::ToBase64String([IO.File]::ReadAllBytes((Join-Path $dir 'img\gato-microfone.png')))
$html = $html.Replace('src="img/gato-microfone.png"', 'src="data:image/png;base64,' + $gato + '"')
[IO.File]::WriteAllText((Join-Path $dir 'index.html'), $html, $utf8)
"index.html gerado com $($data.Count) músicas"

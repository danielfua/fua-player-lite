$ErrorActionPreference='Stop'
$root=Split-Path $PSScriptRoot -Parent
$app=Join-Path $root 'app'
$cache=Join-Path $root '.deps'
New-Item -ItemType Directory -Force $cache,(Join-Path $app 'fua-native/runtime'),(Join-Path $app 'licenses')|Out-Null
$lock=Get-Content -Raw (Join-Path $root 'dependencies.lock.json')|ConvertFrom-Json
foreach($dependency in $lock){$archive=Join-Path $cache $dependency.file;New-Item -ItemType Directory -Force (Split-Path $archive -Parent)|Out-Null;if(!(Test-Path -LiteralPath $archive)){Invoke-WebRequest -Uri $dependency.url -OutFile $archive};$digest=(Get-FileHash -Algorithm SHA256 -LiteralPath $archive).Hash.ToLowerInvariant();if($digest -ne $dependency.sha256){throw "SHA-256 invalido: $($dependency.id)"};$destination=Join-Path $cache $dependency.id;New-Item -ItemType Directory -Force $destination|Out-Null;& tar.exe -xf $archive -C $destination;if($LASTEXITCODE -ne 0){throw "Falha ao extrair $($dependency.id)"}}
Get-ChildItem -LiteralPath (Join-Path $cache 'mpv') -Filter '*.dll' -File | Copy-Item -Destination (Join-Path $app 'fua-native/runtime') -Force
if(!(Test-Path -LiteralPath (Join-Path $app 'fua-native/runtime/orender.dll'))){throw 'orender.dll nao encontrada no SDK libmpv-omniphony'}
$media=Get-ChildItem -LiteralPath (Join-Path $cache 'mediainfo') -Filter MediaInfo.dll -Recurse|Select-Object -First 1
if(!$media){throw 'MediaInfo.dll nao encontrada no pacote'}
Copy-Item -LiteralPath $media.FullName -Destination (Join-Path $app 'fua-native/runtime/MediaInfo.dll') -Force
Copy-Item (Join-Path $root 'licenses/*') (Join-Path $app 'licenses') -Force
Copy-Item -LiteralPath (Join-Path $cache 'mpv-extractor/mpv.exe') -Destination (Join-Path $app 'fua-native/runtime/mpv.exe') -Force
Copy-Item -LiteralPath (Join-Path $cache 'naudio/lib/net35/NAudio.dll') -Destination (Join-Path $app 'fua-native/NAudio.dll') -Force
Write-Output 'Dependencias verificadas e prontas.'

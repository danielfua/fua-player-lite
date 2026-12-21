# Fua Player Lite

Edicao leve e somente de reproducao do [Fua Player](https://github.com/danielfua/fua-player), para Windows x64. Sem biblioteca, catalogo, elenco, episodios, voz, Node ou WebView2: abra um video com Ctrl+O, arraste para a tela inicial ou arraste sobre o executavel.

Mantem o mecanismo de reproducao da versao completa: HDR/HDR10+, HDR XP, RTX HDR, Anime4K, audio, legendas, previas, capturas e retomada de arquivos locais.

## Sound X e equalizador

- **Sound X (experimental, desligado por padrao)** em Configuracoes > Audio: renderiza os objetos de altura de faixas Dolby Atmos/DTS:X para fone comum. Logo branca desligado e X azul ligado, icone SX clicavel na barra, tecla **O** liga/desliga e **Shift+O** mostra/oculta os pontos dos objetos. Nao e Dolby Atmos oficial/certificado. Na primeira ativacao o player baixa o componente Sound X separadamente, conferindo o SHA-256; ele nao vem no pacote por licenciamento. Nesse modo, desligue o DTS/som espacial do fone e do Windows.
- **Equalizador** de 10 bandas (31 Hz a 16 kHz, ±12 dB) com presets Flat, Voz/dialogo, Cinema, Graves e Agudos, ao vivo e salvo.
- Abrir as Configuracoes nao pausa o filme.

## Uso

Extraia todo o ZIP da release e abra `FuaPlayerLite.exe`. Requer Windows x64 e .NET Framework 4.8. Configuracoes e retomada ficam em `data`, dentro da pasta do pacote, separadas da versao completa.

## Compilar

No Windows, com PowerShell:

```powershell
./scripts/get-dependencies.ps1
./scripts/build-lite-release.ps1
```

O resultado fica em `dist/FuaPlayerLite-Portable-<versao>-Windows-x64.zip`, com SHA256 ao lado. As dependencias sao baixadas das fontes oficiais e conferidas pelo SHA-256 de `dependencies.lock.json`.

## Licenca

GPL-3.0, como o Fua Player. Componentes de terceiros em `licenses/`.

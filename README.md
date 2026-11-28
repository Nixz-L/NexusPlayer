# Nexus Player

Player de músicas **locais** para Android, com visual escuro e roxo, núcleo em Rust e áudio via **mpv/FFmpeg**.
Sem contas, sem anúncios e sem depender de internet: ele toca o que já está no seu aparelho.

> English: a local-music player for Android (Flutter UI + Rust core + libmpv/FFmpeg audio engine). Offline, no accounts, no ads.

## Recursos

- Biblioteca com as músicas do aparelho, capas de álbum e busca
- Playlists reais: criar, renomear, excluir, adicionar/remover faixas e **trocar a capa** com uma foto da galeria
- Reprodução com fila, shuffle, repeat e controle de posição
- Notificação de mídia com capa e botões de controle
- **Temas de cor**: 10 cores prontas ou qualquer cor em RGB
- **Fontes personalizadas**: pixel, futurista, manuscrita e mais, todas embutidas (funciona offline)
- Animações leves e interface pensada para rodar bem em celulares modestos
- Formatos suportados pelo mpv/FFmpeg (MP3, FLAC, WAV, AAC, ALAC, OPUS e outros)

## Instalar

1. Abra a página de **Releases** deste repositório e baixe o arquivo `Nexus-Player-<versão>.apk`.
2. No celular, permita instalar apps de fontes desconhecidas para o navegador/gerenciador de arquivos usado.
3. Abra o APK e instale. Na primeira vez o app pede acesso aos arquivos de áudio e às notificações.

Requisitos: Android com processador **ARM64** (a maioria dos celulares atuais).
Cada Release traz o hash SHA-256 do APK para você conferir o download.

## Compilar do código-fonte

Você precisa de: Flutter, Rust (com o alvo `aarch64-linux-android`), Android SDK/NDK e CMake.

```
flutter pub get
flutter build apk --release --target-platform android-arm64
```

As bibliotecas nativas `libmpv.so` e as do FFmpeg (ARM64) **não ficam no repositório** (binários grandes). Elas foram obtidas a partir do projeto [mpv-android](https://github.com/mpv-android/mpv-android) e devem ficar em `android/app/src/main/jniLibs/arm64-v8a/` antes de compilar.

Mais detalhes em `docs/BUILDING.md` e `docs/RELEASE.md`. Avisos de licença: `THIRD_PARTY_LICENSES.md` e a pasta `THIRD_PARTY_NOTICES/`.

Para assinar um APK de release com a sua chave, crie `android/key.properties` (já ignorado pelo Git) com `storePassword`, `keyPassword`, `keyAlias` e `storeFile`.

## Arquitetura

```
Flutter/Dart (interface)
   -> Flutter Rust Bridge
      -> núcleo Rust (fila, histórico, shuffle, repeat, estado)
         -> libmpv -> FFmpeg
Kotlin/Android: biblioteca de mídia, notificação e serviço de reprodução
```

## Licença

Nexus Player é software livre sob a **GNU GPL v3**. Veja o arquivo `LICENSE`.
Bibliotecas e fontes de terceiros têm suas próprias licenças: veja `THIRD_PARTY_LICENSES.md`.

Criado por [Nixz](https://github.com/Nixz-L).
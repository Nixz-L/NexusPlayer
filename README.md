# Nexus Player

Player de mÃºsicas **locais** para Android, com visual escuro e roxo, nÃºcleo em Rust e Ã¡udio via **mpv/FFmpeg**.
Sem contas, sem anÃºncios e sem depender de internet: ele toca o que jÃ¡ estÃ¡ no seu aparelho.

> English: a local-music player for Android (Flutter UI + Rust core + libmpv/FFmpeg audio engine). Offline, no accounts, no ads.

## Recursos

- Biblioteca com as mÃºsicas do aparelho, capas de Ã¡lbum e busca
- Playlists reais: criar, renomear, excluir, adicionar/remover faixas e **trocar a capa** com uma foto da galeria
- ReproduÃ§Ã£o com fila, shuffle, repeat e controle de posiÃ§Ã£o
- NotificaÃ§Ã£o de mÃ­dia com capa e botÃµes de controle
- **Temas de cor**: 10 cores prontas ou qualquer cor em RGB
- **Fontes personalizadas**: pixel, futurista, manuscrita e mais, todas embutidas (funciona offline)
- AnimaÃ§Ãµes leves e interface pensada para rodar bem em celulares modestos
- Formatos suportados pelo mpv/FFmpeg (MP3, FLAC, WAV, AAC, ALAC, OPUS e outros)

## Instalar

1. Abra a pÃ¡gina de **Releases** deste repositÃ³rio e baixe o arquivo `Nexus-Player-<versÃ£o>.apk`.
2. No celular, permita instalar apps de fontes desconhecidas para o navegador/gerenciador de arquivos usado.
3. Abra o APK e instale. Na primeira vez o app pede acesso aos arquivos de Ã¡udio e Ã s notificaÃ§Ãµes.

Requisitos: Android com processador **ARM64** (a maioria dos celulares atuais).
Cada Release traz o hash SHA-256 do APK para vocÃª conferir o download.

## Compilar do cÃ³digo-fonte

VocÃª precisa de: Flutter, Rust (com o alvo `aarch64-linux-android`), Android SDK/NDK e CMake.

```
flutter pub get
flutter build apk --release --target-platform android-arm64
```

As bibliotecas nativas `libmpv.so` e as do FFmpeg (ARM64) **nÃ£o ficam no repositÃ³rio** (binÃ¡rios grandes). Elas foram obtidas a partir do projeto [mpv-android](https://github.com/mpv-android/mpv-android) e devem ficar em `android/app/src/main/jniLibs/arm64-v8a/` antes de compilar.

Mais detalhes em `docs/BUILDING.md` e `docs/RELEASE.md`. Avisos de licenÃ§a: `THIRD_PARTY_LICENSES.md` e a pasta `THIRD_PARTY_NOTICES/`.

Para assinar um APK de release com a sua chave, crie `android/key.properties` (jÃ¡ ignorado pelo Git) com `storePassword`, `keyPassword`, `keyAlias` e `storeFile`.

## Arquitetura

```
Flutter/Dart (interface)
   -> Flutter Rust Bridge
      -> nÃºcleo Rust (fila, histÃ³rico, shuffle, repeat, estado)
         -> libmpv -> FFmpeg
Kotlin/Android: biblioteca de mÃ­dia, notificaÃ§Ã£o e serviÃ§o de reproduÃ§Ã£o
```

## LicenÃ§a

Nexus Player Ã© software livre sob a **GNU GPL v3**. Veja o arquivo `LICENSE`.
Bibliotecas e fontes de terceiros tÃªm suas prÃ³prias licenÃ§as: veja `THIRD_PARTY_LICENSES.md`.

Criado por [Nixz](https://github.com/Nixz-L).
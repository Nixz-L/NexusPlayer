# LicenÃ§as de terceiros

O Nexus Player Ã© distribuÃ­do sob a **GNU GPL v3 ou posterior** (ver `LICENSE`).
Os textos completos das licenÃ§as dos componentes de terceiros ficam na pasta `THIRD_PARTY_NOTICES/`:

- `NATIVE_DEPENDENCIES.md`: bibliotecas nativas (mpv, FFmpeg e dependÃªncias)
- `NATIVE_SOURCE_LICENSES/`: textos de licenÃ§a do cÃ³digo-fonte dessas bibliotecas (projeto mpv-android)
- `DART_DEPENDENCIES.csv` e `DART_SDK_LICENSE.txt`: pacotes e SDK Dart
- `FLUTTER_FRAMEWORK_LICENSE.txt` e `FLUTTER_ENGINE_LICENSES.txt`: Flutter

## Bibliotecas nativas (dentro do APK)

O APK inclui o mpv (libmpv) e o FFmpeg, obtidos a partir do projeto mpv-android e redistribuÃ­dos sem modificaÃ§Ãµes.
O FFmpeg foi compilado com `--enable-gpl`; por isso o conjunto Ã© distribuÃ­do sob GPL, compatÃ­vel com a licenÃ§a do Nexus Player.

| Componente | CÃ³digo-fonte |
|---|---|
| mpv / libmpv | https://github.com/mpv-player/mpv |
| FFmpeg | https://github.com/FFmpeg/FFmpeg |
| Scripts de compilaÃ§Ã£o (mpv-android) | https://github.com/mpv-android/mpv-android |

ConfiguraÃ§Ã£o de compilaÃ§Ã£o do FFmpeg detectada na build distribuÃ­da:

```
--disable-devices --disable-doc --disable-encoders --disable-muxers --disable-programs --disable-static --disable-stripping --disable-vulkan --enable-cross-compile --enable-encoder --enable-gpl --enable-jni --enable-libdav1d --enable-libxml2 --enable-mbedtls --enable-mediacodec --enable-muxer --enable-shared --enable-version3
```

## Fontes (SIL Open Font License 1.1)

Pixelify Sans, Silkscreen, VT323, Press Start 2P, Tiny5, Jersey 10, Orbitron, Poppins, Pacifico e Bangers.
Obtidas do repositÃ³rio Google Fonts (https://github.com/google/fonts). O texto da licenÃ§a de cada famÃ­lia estÃ¡ em `assets/fonts/licenses/`.

## Pacotes Dart/Flutter

Flutter, `shared_preferences`, `path_provider`, `image_picker` e `url_launcher` usam licenÃ§as BSD-3-Clause; `flutter_rust_bridge` usa MIT.
A lista completa com versÃµes estÃ¡ em `THIRD_PARTY_NOTICES/DART_DEPENDENCIES.csv`.
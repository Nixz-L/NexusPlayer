import "package:flutter/foundation.dart";
import "package:flutter/painting.dart";
import "package:shared_preferences/shared_preferences.dart";

/// Cor de destaque do app. Todas as outras cores roxas do app sao derivadas
/// dela (mesma luminosidade, matiz girada), entao trocar a cor troca o tema.
class NexusTheme {
  NexusTheme._();

  static const Color defaultAccent = Color(0xFFAA55FF);
  static const double _baseHue = 270.0;
  static const String _key = "nexus_theme_accent";

  static const List<Color> presets = [
    Color(0xFFAA55FF),
    Color(0xFF4D8DFF),
    Color(0xFF22D3EE),
    Color(0xFF3DDC84),
    Color(0xFFB6E23B),
    Color(0xFFFFC857),
    Color(0xFFFF8A3D),
    Color(0xFFFF4D5E),
    Color(0xFFFF5CB8),
    Color(0xFFE6E6F0),
  ];

  static final ValueNotifier<Color> accent = ValueNotifier<Color>(
    defaultAccent,
  );

  static final Map<int, Color> _cache = <int, Color>{};

  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getInt(_key);
      if (stored != null) setAccent(Color(stored));
    } catch (_) {}
  }

  static Future<void> save() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setInt(_key, accent.value.toARGB32());
    } catch (_) {}
  }

  static void setAccent(Color value) {
    final opaque = Color(0xFF000000 | (value.toARGB32() & 0x00FFFFFF));
    if (opaque == accent.value) return;
    _cache.clear();
    accent.value = opaque;
  }

  /// Cor de destaque pronta para uso (nunca escura demais para ler no fundo preto).
  static Color get color {
    final hsl = HSLColor.fromColor(accent.value);
    if (hsl.lightness >= 0.40 && hsl.lightness <= 0.88) return accent.value;
    final lightness = hsl.lightness.clamp(0.40, 0.88).toDouble();
    return hsl.withLightness(lightness).toColor();
  }

  /// Gira o matiz de uma cor roxa original para o matiz do tema atual.
  static Color tint(int argb) {
    final cached = _cache[argb];
    if (cached != null) return cached;

    final base = HSLColor.fromColor(Color(argb));
    final target = HSLColor.fromColor(color);
    final shift = target.hue - _baseHue;
    final scale = 0.15 + 0.85 * target.saturation;

    final result = base
        .withHue((base.hue + shift) % 360.0)
        .withSaturation((base.saturation * scale).clamp(0.0, 1.0).toDouble())
        .toColor();

    _cache[argb] = result;
    return result;
  }
}

Color tc(int argb) => NexusTheme.tint(argb);
import "package:flutter/foundation.dart";
import "package:shared_preferences/shared_preferences.dart";

class NexusFontOption {
  final String label;
  final String? family;
  final double scale;

  const NexusFontOption(this.label, this.family, this.scale);
}

/// Fonte escolhida pelo usuario (nula = fonte padrao do sistema).
class NexusFonts {
  NexusFonts._();

  static const String _key = "nexus_font_family";

  static const List<NexusFontOption> options = [
    NexusFontOption("Padr\u00e3o do sistema", null, 1.0),
    NexusFontOption("Pixelify Sans", "PixelifySans", 1),
    NexusFontOption("Silkscreen", "Silkscreen", 0.85),
    NexusFontOption("VT323", "VT323", 1.2),
    NexusFontOption("Press Start 2P", "PressStart2P", 0.6),
    NexusFontOption("Tiny5", "Tiny5", 1),
    NexusFontOption("Jersey 10", "Jersey10", 1.15),
    NexusFontOption("Orbitron", "Orbitron", 0.92),
    NexusFontOption("Poppins", "Poppins", 0.95),
    NexusFontOption("Pacifico", "Pacifico", 1),
    NexusFontOption("Bangers", "Bangers", 1.1),
  ];

  static final ValueNotifier<String?> family = ValueNotifier<String?>(null);

  static NexusFontOption get current {
    return options.firstWhere(
      (option) => option.family == family.value,
      orElse: () => options.first,
    );
  }

  static Future<void> load() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final stored = prefs.getString(_key);
      if (stored != null && options.any((option) => option.family == stored)) {
        family.value = stored;
      }
    } catch (_) {}
  }

  static Future<void> select(NexusFontOption option) async {
    family.value = option.family;
    try {
      final prefs = await SharedPreferences.getInstance();
      if (option.family == null) {
        await prefs.remove(_key);
      } else {
        await prefs.setString(_key, option.family!);
      }
    } catch (_) {}
  }
}
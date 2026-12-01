import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../../features/village/domain/village_state.dart';

class VillageStorage {
  VillageStorage({SharedPreferencesAsync? preferences})
    : _preferences = preferences ?? SharedPreferencesAsync();

  final SharedPreferencesAsync _preferences;

  static const String storageKey = 'christmas_village_save_v1';

  Future<VillageState?> load() async {
    final raw = await _preferences.getString(storageKey);

    if (raw == null || raw.isEmpty) {
      return null;
    }

    final decoded = jsonDecode(raw);

    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Ungültiger Spielstand.');
    }

    return VillageState.fromJson(decoded);
  }

  Future<void> save(VillageState state) async {
    final json = jsonEncode(state.toJson());

    await _preferences.setString(storageKey, json);
  }

  Future<void> clear() async {
    await _preferences.remove(storageKey);
  }

  String exportVillage(VillageState state) {
    const encoder = JsonEncoder.withIndent('  ');

    return encoder.convert(state.toJson());
  }

  VillageState importVillage(String source) {
    final decoded = jsonDecode(source);

    if (decoded is! Map<String, dynamic>) {
      throw const FormatException('Ungültiger Spielstand.');
    }

    return VillageState.fromJson(decoded);
  }
}

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/village_item.dart';
import '../domain/village_item_type.dart';
import '../domain/village_state.dart';

final villageProvider = NotifierProvider<VillageController, VillageState>(
  VillageController.new,
);

class VillageController extends Notifier<VillageState> {
  static const int gridSize = 8;

  int _nextId = 0;

  @override
  VillageState build() {
    return _initialState();
  }

  VillageState _initialState() {
    return VillageState(
      snowflakes: 500,
      items: const [],
      unlockedTypes: {
        VillageItemType.house,
        VillageItemType.tree,
        VillageItemType.snowman,
        VillageItemType.road,
      },
    );
  }

  void selectItem(VillageItemType type) {
    if (!state.unlockedTypes.contains(type)) {
      return;
    }

    state = state.copyWith(selectedType: type, mode: VillageMode.build);
  }

  void setMode(VillageMode mode) {
    state = state.copyWith(mode: mode);
  }

  bool isInsideGrid(int x, int y) {
    return x >= 0 && y >= 0 && x < gridSize && y < gridSize;
  }

  bool isOccupied(int x, int y) {
    return state.items.any((item) => item.x == x && item.y == y);
  }

  VillageItem? itemAt(int x, int y) {
    for (final item in state.items) {
      if (item.x == x && item.y == y) {
        return item;
      }
    }

    return null;
  }

  String? placeItem(int x, int y) {
    final type = state.selectedType;

    if (!isInsideGrid(x, y)) {
      return 'Position außerhalb des Spielfelds.';
    }

    if (isOccupied(x, y)) {
      return 'Dieses Feld ist bereits belegt.';
    }

    if (!state.unlockedTypes.contains(type)) {
      return 'Dieses Gebäude ist noch gesperrt.';
    }

    if (state.snowflakes < type.cost) {
      return 'Nicht genügend Schneeflocken.';
    }

    final item = VillageItem(id: 'item_${_nextId++}', type: type, x: x, y: y);

    state = state.copyWith(
      snowflakes: state.snowflakes - type.cost,
      items: [...state.items, item],
    );

    return null;
  }

  void removeItem(String id) {
    state = state.copyWith(
      items: state.items.where((item) => item.id != id).toList(),
    );
  }

  void toggleLights(String id) {
    state = state.copyWith(
      items: [
        for (final item in state.items)
          if (item.id == id && item.type.supportsLighting)
            item.copyWith(lightsEnabled: !item.lightsEnabled)
          else
            item,
      ],
    );
  }

  void toggleNightMode() {
    state = state.copyWith(isNight: !state.isNight);
  }

  void toggleSnow() {
    state = state.copyWith(snowEnabled: !state.snowEnabled);
  }

  void unlockItem(VillageItemType type) {
    state = state.copyWith(unlockedTypes: {...state.unlockedTypes, type});
  }

  void unlockAllItems() {
    state = state.copyWith(unlockedTypes: VillageItemType.values.toSet());
  }

  void addSnowflakes(int amount) {
    if (amount <= 0) return;

    state = state.copyWith(snowflakes: state.snowflakes + amount);
  }

  String? handleTileTap(int x, int y) {
    if (!isInsideGrid(x, y)) {
      return 'Ungültige Position.';
    }

    final existing = itemAt(x, y);

    switch (state.mode) {
      case VillageMode.build:
        return placeItem(x, y);

      case VillageMode.lighting:
        if (existing == null) {
          return 'Wähle ein Gebäude aus.';
        }

        if (!existing.type.supportsLighting) {
          return 'Dieses Objekt ist nicht beleuchtbar.';
        }

        toggleLights(existing.id);

        return null;

      case VillageMode.remove:
        if (existing == null) {
          return 'Dieses Feld ist bereits leer.';
        }

        removeItem(existing.id);

        return null;
    }
  }

  void resetVillage() {
    state = _initialState();
  }
}

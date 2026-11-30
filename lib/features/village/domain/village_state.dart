import 'village_item.dart';
import 'village_item_type.dart';

enum VillageMode { build, lighting, remove }

class VillageState {
  VillageState({
    required this.snowflakes,
    required List<VillageItem> items,
    required Set<VillageItemType> unlockedTypes,
    this.selectedType = VillageItemType.house,
    this.mode = VillageMode.build,
    this.isNight = false,
    this.snowEnabled = true,
  }) : items = List.unmodifiable(items),
       unlockedTypes = Set.unmodifiable(unlockedTypes);

  final int snowflakes;

  final List<VillageItem> items;
  final Set<VillageItemType> unlockedTypes;

  final VillageItemType selectedType;
  final VillageMode mode;

  final bool isNight;
  final bool snowEnabled;

  VillageState copyWith({
    int? snowflakes,
    List<VillageItem>? items,
    Set<VillageItemType>? unlockedTypes,
    VillageItemType? selectedType,
    VillageMode? mode,
    bool? isNight,
    bool? snowEnabled,
  }) {
    return VillageState(
      snowflakes: snowflakes ?? this.snowflakes,
      items: items ?? this.items,
      unlockedTypes: unlockedTypes ?? this.unlockedTypes,
      selectedType: selectedType ?? this.selectedType,
      mode: mode ?? this.mode,
      isNight: isNight ?? this.isNight,
      snowEnabled: snowEnabled ?? this.snowEnabled,
    );
  }
}

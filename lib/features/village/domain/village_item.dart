import 'village_item_type.dart';

class VillageItem {
  const VillageItem({
    required this.id,
    required this.type,
    required this.x,
    required this.y,
    this.lightsEnabled = false,
  });

  final String id;
  final VillageItemType type;

  final int x;
  final int y;

  final bool lightsEnabled;

  VillageItem copyWith({
    String? id,
    VillageItemType? type,
    int? x,
    int? y,
    bool? lightsEnabled,
  }) {
    return VillageItem(
      id: id ?? this.id,
      type: type ?? this.type,
      x: x ?? this.x,
      y: y ?? this.y,
      lightsEnabled: lightsEnabled ?? this.lightsEnabled,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'type': type.name,
      'x': x,
      'y': y,
      'lightsEnabled': lightsEnabled,
    };
  }

  factory VillageItem.fromJson(Map<String, dynamic> json) {
    return VillageItem(
      id: json['id'] as String,
      type: VillageItemType.values.byName(json['type'] as String),
      x: json['x'] as int,
      y: json['y'] as int,
      lightsEnabled: json['lightsEnabled'] as bool? ?? false,
    );
  }
}

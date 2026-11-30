import 'package:christmasvillage/core/snow_fall.dart';
import 'package:material_ui/material_ui.dart';

import '../../domain/village_item.dart';
import '../../domain/village_item_type.dart';

class VillageBuilding extends StatelessWidget {
  const VillageBuilding({super.key, required this.item});

  final VillageItem item;

  IconData get fallbackIcon => switch (item.type) {
    VillageItemType.house => Icons.home_rounded,
    VillageItemType.tree => Icons.park,
    VillageItemType.snowman => Icons.ac_unit,
    VillageItemType.streetLamp => Icons.lightbulb,
    VillageItemType.road => Icons.horizontal_rule,
    VillageItemType.bakery => Icons.bakery_dining,
    VillageItemType.church => Icons.church,
    VillageItemType.christmasMarket => Icons.storefront,
    VillageItemType.christmasTree => Icons.park,
    VillageItemType.iceRink => Icons.ice_skating,
    VillageItemType.santaHouse => Icons.card_giftcard,
  };

  Widget _buildFallback() {
    return Center(
      child: FittedBox(
        child: Icon(
          fallbackIcon,
          size: 40,
          color: item.lightsEnabled ? Colors.amber : Colors.blueGrey,
        ),
      ),
    );
  }

  Widget _buildImage() {
    final assetPath = item.lightsEnabled
        ? item.type.illuminatedAssetPath
        : item.type.assetPath;

    return Image.asset(
      assetPath,
      fit: BoxFit.contain,
      filterQuality: FilterQuality.medium,
      errorBuilder: (context, error, stackTrace) {
        if (assetPath == item.type.assetPath) {
          return _buildFallback();
        }

        return Image.asset(
          item.type.assetPath,
          fit: BoxFit.contain,
          filterQuality: FilterQuality.medium,
          errorBuilder: (context, error, stackTrace) {
            return _buildFallback();
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final building = AnimatedContainer(
      duration: const Duration(milliseconds: 300),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),

        boxShadow: item.lightsEnabled
            ? [
                BoxShadow(
                  color: Colors.amber.withValues(alpha: 0.4),
                  blurRadius: 16,
                  spreadRadius: 2,
                ),
              ]
            : const [],
      ),

      child: Padding(padding: const EdgeInsets.all(2), child: _buildImage()),
    );

    if (!item.type.catchesSnow) {
      return building;
    }

    return SnowCatcher(id: item.id, maxSnowDepth: 8, child: building);
  }
}

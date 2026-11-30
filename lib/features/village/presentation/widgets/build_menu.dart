import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/village_controller.dart';
import '../../domain/village_item_type.dart';
import '../../domain/village_state.dart';

class BuildMenu extends ConsumerWidget {
  const BuildMenu({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(villageProvider);

    final controller = ref.read(villageProvider.notifier);

    return SizedBox(
      height: 150,

      child: ListView.separated(
        scrollDirection: Axis.horizontal,

        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

        itemCount: VillageItemType.values.length,

        separatorBuilder: (_, _) {
          return const SizedBox(width: 8);
        },

        itemBuilder: (context, index) {
          final type = VillageItemType.values[index];

          final isUnlocked = state.unlockedTypes.contains(type);

          final isSelected =
              state.selectedType == type && state.mode == VillageMode.build;

          final canAfford = state.snowflakes >= type.cost;

          return SizedBox(
            width: 110,

            child: Card(
              color: isSelected
                  ? const Color(0xFF66532E)
                  : const Color(0xFF142338),

              clipBehavior: Clip.antiAlias,

              child: InkWell(
                onTap: isUnlocked ? () => controller.selectItem(type) : null,

                child: Padding(
                  padding: const EdgeInsets.all(8),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      Expanded(
                        child: isUnlocked
                            ? Image.asset(
                                type.assetPath,
                                fit: BoxFit.contain,
                                filterQuality: FilterQuality.medium,

                                errorBuilder: (_, _, _) {
                                  return const Icon(
                                    Icons.construction,
                                    size: 36,
                                  );
                                },
                              )
                            : const Icon(
                                Icons.lock_outline,
                                size: 36,
                                color: Colors.grey,
                              ),
                      ),

                      const SizedBox(height: 4),

                      Text(
                        type.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,

                        style: const TextStyle(fontSize: 12),
                      ),

                      Text(
                        isUnlocked ? '${type.cost} ❄' : 'Gesperrt',

                        style: TextStyle(
                          color: !isUnlocked
                              ? Colors.grey
                              : canAfford
                              ? Colors.lightBlueAccent
                              : Colors.redAccent,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

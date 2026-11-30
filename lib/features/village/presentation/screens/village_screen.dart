import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/village_controller.dart';
import '../../domain/village_state.dart';
import '../widgets/build_menu.dart';
import '../widgets/village_board.dart';
import '../widgets/village_toolbar.dart';

class VillageScreen extends ConsumerWidget {
  const VillageScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(villageProvider);

    final controller = ref.read(villageProvider.notifier);

    const totalFields = VillageController.gridSize * VillageController.gridSize;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Christmas Village'),

        actions: [
          IconButton(
            tooltip: 'Schnee umschalten',

            onPressed: controller.toggleSnow,

            icon: Icon(
              state.snowEnabled ? Icons.ac_unit : Icons.ac_unit_outlined,
            ),
          ),

          IconButton(
            tooltip: 'Tag / Nacht wechseln',

            onPressed: controller.toggleNightMode,

            icon: Icon(state.isNight ? Icons.wb_sunny : Icons.dark_mode),
          ),

          PopupMenuButton<String>(
            onSelected: (value) {
              switch (value) {
                case 'reward':
                  if (kDebugMode) {
                    controller.addSnowflakes(100);
                  }
                  break;

                case 'unlock':
                  if (kDebugMode) {
                    controller.unlockAllItems();
                  }
                  break;

                case 'reset':
                  _confirmReset(context, controller);
                  break;
              }
            },

            itemBuilder: (context) => [
              if (kDebugMode) ...[
                const PopupMenuItem(
                  value: 'reward',
                  child: Text('Debug: +100 Schneeflocken'),
                ),

                const PopupMenuItem(
                  value: 'unlock',
                  child: Text('Debug: Alles freischalten'),
                ),
              ],

              const PopupMenuItem(
                value: 'reset',
                child: Text('Dorf zurücksetzen'),
              ),
            ],
          ),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(16),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Row(
                    children: [
                      const Icon(Icons.ac_unit, color: Colors.lightBlueAccent),

                      const SizedBox(width: 8),

                      Text(
                        '${state.snowflakes}',

                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  Text(
                    '${state.items.length} / '
                    '$totalFields Felder',
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(12),

                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final boardSize =
                        constraints.maxWidth < constraints.maxHeight
                        ? constraints.maxWidth
                        : constraints.maxHeight;

                    return Center(
                      child: SizedBox.square(
                        dimension: boardSize,
                        child: const VillageBoard(),
                      ),
                    );
                  },
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(8),

              child: Text(switch (state.mode) {
                VillageMode.build => 'Wähle ein Objekt und ein freies Feld.',

                VillageMode.lighting => 'Wähle ein Gebäude zum Beleuchten.',

                VillageMode.remove => 'Wähle ein Objekt zum Entfernen.',
              }, textAlign: TextAlign.center),
            ),

            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12),
              child: FittedBox(fit: BoxFit.scaleDown, child: VillageToolbar()),
            ),

            const SizedBox(height: 8),

            const BuildMenu(),
          ],
        ),
      ),
    );
  }

  Future<void> _confirmReset(
    BuildContext context,
    VillageController controller,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,

      builder: (context) {
        return AlertDialog(
          title: const Text('Dorf zurücksetzen?'),

          content: const Text(
            'Alle platzierten Gebäude und dein '
            'bisheriger Fortschritt gehen verloren.',
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text('Abbrechen'),
            ),

            FilledButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text('Zurücksetzen'),
            ),
          ],
        );
      },
    );

    if (confirmed == true && context.mounted) {
      controller.resetVillage();
    }
  }
}

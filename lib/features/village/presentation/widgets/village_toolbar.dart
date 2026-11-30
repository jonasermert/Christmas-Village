import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/village_controller.dart';
import '../../domain/village_state.dart';

class VillageToolbar extends ConsumerWidget {
  const VillageToolbar({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(villageProvider.select((state) => state.mode));

    final controller = ref.read(villageProvider.notifier);

    return SegmentedButton<VillageMode>(
      segments: const [
        ButtonSegment(
          value: VillageMode.build,
          icon: Icon(Icons.construction),
          label: Text('Bauen'),
        ),

        ButtonSegment(
          value: VillageMode.lighting,
          icon: Icon(Icons.lightbulb_outline),
          label: Text('Licht'),
        ),

        ButtonSegment(
          value: VillageMode.remove,
          icon: Icon(Icons.delete_outline),
          label: Text('Entfernen'),
        ),
      ],

      selected: {mode},

      showSelectedIcon: false,

      onSelectionChanged: (selection) {
        controller.setMode(selection.first);
      },
    );
  }
}

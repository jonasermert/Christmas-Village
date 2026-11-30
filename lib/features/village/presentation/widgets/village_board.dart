import 'package:christmasvillage/core/snow_fall.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../application/village_controller.dart';
import '../painters/village_grid_painter.dart';
import 'village_building.dart';

class VillageBoard extends ConsumerWidget {
  const VillageBoard({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(villageProvider);

    final controller = ref.read(villageProvider.notifier);

    const gridSize = VillageController.gridSize;

    return AspectRatio(
      aspectRatio: 1,

      child: LayoutBuilder(
        builder: (context, constraints) {
          final cellWidth = constraints.maxWidth / gridSize;

          final cellHeight = constraints.maxHeight / gridSize;

          if (cellWidth <= 0 || cellHeight <= 0) {
            return const SizedBox.shrink();
          }

          return ClipRRect(
            borderRadius: BorderRadius.circular(16),

            child: SnowFall(
              numberOfFlakes: state.snowEnabled ? 150 : 0,

              child: GestureDetector(
                behavior: HitTestBehavior.opaque,

                onTapUp: (details) {
                  final x = (details.localPosition.dx / cellWidth).floor();

                  final y = (details.localPosition.dy / cellHeight).floor();

                  final error = controller.handleTileTap(x, y);

                  if (error != null) {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(
                        SnackBar(
                          content: Text(error),
                          duration: const Duration(seconds: 1),
                        ),
                      );
                  }
                },

                child: Stack(
                  fit: StackFit.expand,

                  children: [
                    Positioned.fill(
                      child: RepaintBoundary(
                        child: CustomPaint(
                          painter: VillageGridPainter(
                            gridSize: gridSize,
                            isNight: state.isNight,
                          ),
                        ),
                      ),
                    ),

                    for (final item in state.items)
                      Positioned(
                        key: ValueKey(item.id),
                        left: item.x * cellWidth,
                        top: item.y * cellHeight,
                        width: cellWidth,
                        height: cellHeight,

                        child: VillageBuilding(item: item),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

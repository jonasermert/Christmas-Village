import 'package:christmasvillage/app/app_theme.dart';
import 'package:christmasvillage/features/village/presentation/screens/village_screen.dart';
import 'package:material_ui/material_ui.dart';

class ChristmasVillageApp extends StatelessWidget {
  const ChristmasVillageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Christmas Village',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      home: const VillageScreen(),
    );
  }
}

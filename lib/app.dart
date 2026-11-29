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

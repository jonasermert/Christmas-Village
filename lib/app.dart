import 'package:material_ui/material_ui.dart';

class ChristmasVillageApp extends StatelessWidget {
  const ChristmasVillageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Christmas Village',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF081322),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFE9C987),
          brightness: Brightness.dark,
        ),
      ),
      home: Placeholder(),
    );
  }
}

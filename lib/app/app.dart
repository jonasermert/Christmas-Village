import 'package:christmasvillage/app/app_theme.dart';
import 'package:material_ui/material_ui.dart';

import '../features/village/presentation/screens/village_screen.dart';

class ChristmasVillageApp extends StatelessWidget {
  const ChristmasVillageApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Christmas Village',
      debugShowCheckedModeBanner: false,

      theme: AppTheme.darkTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.dark,

      locale: const Locale('de', 'DE'),

      supportedLocales: const [Locale('de', 'DE'), Locale('en', 'US')],

      localizationsDelegates: GlobalMaterialLocalizations.delegates,

      home: const VillageScreen(),
    );
  }
}

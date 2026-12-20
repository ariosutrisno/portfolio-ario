import 'package:material_ui/material_ui.dart';

import 'core/app_config.dart';
import 'core/design_system.dart';
import 'core/site.dart';
import 'features/portfolio/portfolio_page.dart';

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({
    super.key,
    this.initialDark = false,
    this.assets = const {},
    this.saveTheme,
  });
  final bool initialDark;
  final Set<String> assets;
  final Future<void> Function(bool)? saveTheme;
  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  late bool dark = widget.initialDark;
  final messenger = GlobalKey<ScaffoldMessengerState>();
  Future<void> toggle() async {
    setState(() => dark = !dark);
    try {
      await widget.saveTheme?.call(dark);
    } catch (_) {
      messenger.currentState?.showSnackBar(
        const SnackBar(content: Text('Tema hanya berlaku untuk sesi ini.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) => MediaLibrary(
    assets: widget.assets,
    child: MaterialApp(
      title: AppConfig.appTitle,
      scaffoldMessengerKey: messenger,
      restorationScopeId: 'portfolio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: dark ? ThemeMode.dark : ThemeMode.light,
      themeAnimationDuration: context.accessibleDuration(AppMotion.fast),
      scrollBehavior: const AppScrollBehavior(),
      home: PortfolioPage(onTheme: toggle),
    ),
  );
}

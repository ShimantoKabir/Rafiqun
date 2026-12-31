import 'dart:async';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import 'screens/active_prayer_screen.dart';
import 'screens/home_screen.dart';
import 'theme/app_theme.dart';
import 'view_models/app_view_model.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  unawaited(
    SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
    ]),
  );
  runApp(const SalahCounterApp());
}

class SalahCounterApp extends StatefulWidget {
  const SalahCounterApp({
    super.key,
    this.viewModel,
  });

  final AppViewModel? viewModel;

  @override
  State<SalahCounterApp> createState() => _SalahCounterAppState();
}

class _SalahCounterAppState extends State<SalahCounterApp>
    with WidgetsBindingObserver {
  late final AppViewModel _viewModel;
  late final bool _ownsViewModel;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _ownsViewModel = widget.viewModel == null;
    _viewModel = widget.viewModel ?? AppViewModel();
    unawaited(_viewModel.initialize());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      unawaited(_viewModel.settings.refreshCapabilities());
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    if (_ownsViewModel) {
      _viewModel.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rafiqun',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.dark,
      darkTheme: SalahTheme.dark(),
      home: ListenableBuilder(
        listenable: _viewModel.activePrayer,
        builder: (context, _) {
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 320),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            child: _viewModel.isPrayerActive
                ? ActivePrayerScreen(
                    key: const ValueKey('active_prayer_screen'),
                    activePrayerViewModel: _viewModel.activePrayer,
                    settingsViewModel: _viewModel.settings,
                  )
                : HomeScreen(
                    key: const ValueKey('home_setup_screen'),
                    appViewModel: _viewModel,
                  ),
          );
        },
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:geometry_game/models/level.dart';
import 'package:geometry_game/screens/welcome_screens.dart';
import 'package:geometry_game/services/level_repository.dart';
import 'package:geometry_game/state/app_state.dart';
import 'package:geometry_game/theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(GeometryGameApp(levels: await LevelRepository().loadAll()));
}

class GeometryGameApp extends StatefulWidget {
  const GeometryGameApp({super.key, required this.levels});

  final List<Level> levels;

  @override
  State<GeometryGameApp> createState() => _GeometryGameAppState();
}

class _GeometryGameAppState extends State<GeometryGameApp> {
  late final _state = AppState(levels: widget.levels);

  @override
  void dispose() {
    _state.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AppScope(
    state: _state,
    child: MaterialApp(
      title: 'GiftFit Geometry',
      debugShowCheckedModeBanner: false,
      theme: buildGfTheme(),
      home: const SplashScreen(),
    ),
  );
}

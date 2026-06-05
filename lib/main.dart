import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'app.dart';
import 'state/app_state.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Let Specter's eggshell show through the iOS status bar (dark icons).
  SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle.dark);

  final prefs = await SharedPreferences.getInstance();

  runApp(
    ChangeNotifierProvider(
      create: (_) => AppState(prefs),
      child: const SpecterApp(),
    ),
  );
}

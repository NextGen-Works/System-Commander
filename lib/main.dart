import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'services/lmstudio_service.dart';
import 'services/command_service.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const SystemCommanderApp());
}

class SystemCommanderApp extends StatefulWidget {
  const SystemCommanderApp({super.key});

  @override
  State<SystemCommanderApp> createState() => _SystemCommanderAppState();
}

class _SystemCommanderAppState extends State<SystemCommanderApp> {
  final _lmStudio = LMStudioService();
  final _commandService = CommandService();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'System Commander',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
      home: HomeScreen(
        lmStudio: _lmStudio,
        commandService: _commandService,
      ),
    );
  }
}

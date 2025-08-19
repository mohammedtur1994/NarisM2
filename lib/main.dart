
import 'package:flutter/material.dart';
import 'screens/login_screen.dart';
import 'screens/channel_screen.dart';

void main() {
  runApp(const TTalkieApp());
}

class TTalkieApp extends StatefulWidget {
  const TTalkieApp({super.key});
  @override State<TTalkieApp> createState() => _TTalkieAppState();
}

class _TTalkieAppState extends State<TTalkieApp> {
  String? _username;
  String _lang = 'ar';

  @override
  Widget build(BuildContext context) {
    final rtl = _lang == 'ar' || _lang == 'ku' || _lang == 'tr';
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'T‑Talkie',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
        useMaterial3: true,
      ),
      home: _username == null
        ? LoginScreen(onContinue: (u, l){ setState((){ _username = u; _lang = l; }); })
        : ChannelScreen(username: _username!, langCode: _lang),
    );
  }
}


import 'package:flutter/material.dart';
import '../utils/l10n.dart';

class LoginScreen extends StatefulWidget {
  final Function(String, String) onContinue;
  const LoginScreen({super.key, required this.onContinue});
  @override State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _name = TextEditingController();
  String _lang = 'ar';
  @override
  Widget build(BuildContext context) {
    return FutureBuilder<L10n>(
      future: L10n.load(_lang),
      builder: (context, snap) {
        final t = snap.data;
        final rtl = _lang == 'ar' || _lang == 'ku' || _lang == 'tr';
        return Directionality(
          textDirection: rtl ? TextDirection.rtl : TextDirection.ltr,
          child: Scaffold(
            body: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Spacer(),
                    Text(t?.t('app_name') ?? 'T‑Talkie', style: Theme.of(context).textTheme.headlineMedium),
                    const SizedBox(height: 24),
                    TextField(controller: _name, decoration: InputDecoration(labelText: t?.t('username') ?? 'Username')),
                    const SizedBox(height: 12),
                    DropdownButtonFormField<String>(
                      value: _lang,
                      decoration: InputDecoration(labelText: t?.t('language') ?? 'Language'),
                      items: const [
                        DropdownMenuItem(value: 'ar', child: Text('العربية')),
                        DropdownMenuItem(value: 'en', child: Text('English')),
                        DropdownMenuItem(value: 'ku', child: Text('کوردی (Sorani)')),
                        DropdownMenuItem(value: 'fr', child: Text('Français')),
                        DropdownMenuItem(value: 'it', child: Text('Italiano')),
                        DropdownMenuItem(value: 'es', child: Text('Español')),
                        DropdownMenuItem(value: 'tr', child: Text('Türkçe')),
                        DropdownMenuItem(value: 'tm', child: Text('Türkmençe')),
                      ],
                      onChanged: (v){ setState(()=> _lang = v ?? 'ar'); },
                    ),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: () => widget.onContinue(_name.text.trim().isEmpty ? 'Guest' : _name.text.trim(), _lang),
                      child: Text(t?.t('continue') ?? 'Continue'),
                    ),
                    const Spacer(),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

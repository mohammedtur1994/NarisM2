
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class L10n {
  final Map<String, dynamic> _map;
  L10n(this._map);
  static Future<L10n> load(String code) async {
    final data = await rootBundle.loadString('assets/langs/$code.json');
    return L10n(jsonDecode(data));
  }
  String t(String key) => _map[key] ?? key;
}

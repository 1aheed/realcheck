import 'dart:convert';

import 'package:real_or_fake/models/history_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HistoryService {
  static const String _historyKey = 'history';

  Future<List<HistoryItem>> getHistory() async {
    final prefs = await SharedPreferences.getInstance();
    final historyJson = prefs.getStringList(_historyKey) ?? [];
    return historyJson
        .map((item) => HistoryItem.fromJson(jsonDecode(item)))
        .toList();
  }

  Future<void> addToHistory(HistoryItem item) async {
    final prefs = await SharedPreferences.getInstance();
    final history = await getHistory();
    history.insert(0, item);
    final historyJson =
        history.map((item) => jsonEncode(item.toJson())).toList();
    await prefs.setStringList(_historyKey, historyJson);
  }
}

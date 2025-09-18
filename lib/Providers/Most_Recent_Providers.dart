import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../utils/shared_preferences.dart';

class MostRecentProvider extends ChangeNotifier {
  List<int> mostRecentList = [];

  void getMOstRecentSuraList() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    List<String> mostRecentIndicesAsStringList =
        prefs.getStringList(SharedPreferencesKay.mostRecent) ?? [];
    mostRecentList = mostRecentIndicesAsStringList
        .map((e) => int.parse(e))
        .toList();
    notifyListeners();
  }
}

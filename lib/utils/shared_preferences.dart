import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesKay {
  static const String mostRecent = '';
}

void saveNewSuraList(int newSuraIndex) async {
  final SharedPreferences prefs = await SharedPreferences.getInstance();
  List<String> mostRecentIndices =
      prefs.getStringList(SharedPreferencesKay.mostRecent) ?? [];
  if (mostRecentIndices.contains('$newSuraIndex')) {
    mostRecentIndices.remove('$newSuraIndex');
    mostRecentIndices.insert(0, '$newSuraIndex');
  } else {
    mostRecentIndices.insert(0, '$newSuraIndex');
  }
  if (mostRecentIndices.length > 5) {
    mostRecentIndices.removeLast();
  }
  prefs.setStringList(SharedPreferencesKay.mostRecent, mostRecentIndices);
}

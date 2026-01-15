import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/flashcard.dart';

class StorageService {
  static const String _key = 'flashcards';

  static Future<void> saveFlashcards(List<Flashcard> cards) async {
    final prefs = await SharedPreferences.getInstance();
    final data = cards.map((e) => {'q': e.question, 'a': e.answer}).toList();
    prefs.setString(_key, jsonEncode(data));
  }

  static Future<List<Flashcard>> loadFlashcards() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(_key);
    if (raw == null) return [];
    final decoded = jsonDecode(raw) as List;
    return decoded
        .map((e) => Flashcard(question: e['q'], answer: e['a']))
        .toList();
  }
}

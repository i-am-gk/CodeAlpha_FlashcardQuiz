import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../services/storage_service.dart';
import 'add_edit_flashcard.dart';

class ManageFlashcards extends StatefulWidget {
  const ManageFlashcards({super.key});

  @override
  State<ManageFlashcards> createState() => _ManageFlashcardsState();
}

class _ManageFlashcardsState extends State<ManageFlashcards> {
  List<Flashcard> cards = [];

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    cards = await StorageService.loadFlashcards();
    setState(() {});
  }

  void save() async {
    await StorageService.saveFlashcards(cards);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manage Quizzes')),
      body: ListView.builder(
        itemCount: cards.length,
        itemBuilder:
            (_, i) => ListTile(
              title: Text(cards[i].question),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit),
                    onPressed: () async {
                      final result = await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => AddEditFlashcard(flashcard: cards[i]),
                        ),
                      );
                      if (result != null) {
                        cards[i] = result;
                        save();
                        load();
                      }
                    },
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () {
                      cards.removeAt(i);
                      save();
                      load();
                    },
                  ),
                ],
              ),
            ),
      ),
    );
  }
}

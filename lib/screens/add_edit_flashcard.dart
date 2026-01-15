import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../utils/app_colors.dart';

class AddEditFlashcard extends StatefulWidget {
  final Flashcard? flashcard;

  const AddEditFlashcard({super.key, this.flashcard});

  @override
  State<AddEditFlashcard> createState() => _AddEditFlashcardState();
}

class _AddEditFlashcardState extends State<AddEditFlashcard> {
  late TextEditingController questionController;
  late TextEditingController answerController;

  @override
  void initState() {
    super.initState();
    questionController = TextEditingController(
      text: widget.flashcard?.question ?? '',
    );
    answerController = TextEditingController(
      text: widget.flashcard?.answer ?? '',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.flashcard == null ? 'Add Flashcard' : 'Edit Flashcard',
        ),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: questionController,
              decoration: const InputDecoration(
                labelText: 'Question',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: answerController,
              decoration: const InputDecoration(
                labelText: 'Answer',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.secondary,
                  foregroundColor: Colors.white,
                  textStyle: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                onPressed: () {
                  if (questionController.text.isNotEmpty &&
                      answerController.text.isNotEmpty) {
                    Navigator.pop(
                      context,
                      Flashcard(
                        question: questionController.text,
                        answer: answerController.text,
                      ),
                    );
                  }
                },
                child: const Text('Save Quiz'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

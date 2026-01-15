import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../widgets/flashcard_card.dart';
import '../utils/app_colors.dart';
import '../services/storage_service.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  List<Flashcard> flashcards = [];
  int index = 0;
  bool showAnswer = false;

  @override
  void initState() {
    super.initState();
    load();
  }

  void load() async {
    flashcards = await StorageService.loadFlashcards();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Quiz'),
        backgroundColor: AppColors.primary,
        foregroundColor: Colors.white,
      ),
      body:
          flashcards.isEmpty
              ? const Center(child: Text('No quizzes available'))
              : Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Expanded(
                      child: FlashcardCard(
                        flashcard: flashcards[index],
                        showAnswer: showAnswer,
                      ),
                    ),
                    const SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: () => setState(() => showAnswer = !showAnswer),
                      child: Text(showAnswer ? 'Show Question' : 'Show Answer'),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () {
                            setState(() {
                              showAnswer = false;
                              index =
                                  (index - 1 + flashcards.length) %
                                  flashcards.length;
                            });
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.arrow_forward),
                          onPressed: () {
                            setState(() {
                              showAnswer = false;
                              index = (index + 1) % flashcards.length;
                            });
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
    );
  }
}

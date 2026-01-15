import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../services/storage_service.dart';
import 'quiz_screen.dart';
import 'manage_flashcards.dart';
import 'add_edit_flashcard.dart';
import '../models/flashcard.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.menu_book_rounded, size: 100, color: AppColors.primary),
            const SizedBox(height: 24),
            const Text(
              'Welcome to\nFlashcard Quiz',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),

            _button(
              context: context,
              text: 'Take Quiz',
              icon: Icons.play_arrow,
              color: AppColors.primary,
              screen: const QuizScreen(),
            ),

            _button(
              context: context,
              text: 'Add Quiz',
              icon: Icons.add,
              color: AppColors.secondary,
              screen: const AddEditFlashcard(),
              onReturn: (Flashcard? card) async {
                if (card != null) {
                  final cards = await StorageService.loadFlashcards();
                  cards.add(card);
                  await StorageService.saveFlashcards(cards);
                }
              },
            ),

            _button(
              context: context,
              text: 'Manage Quizzes',
              icon: Icons.settings,
              color: AppColors.primary, // ❌ no gray anymore
              screen: const ManageFlashcards(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _button({
    required BuildContext context,
    required String text,
    required IconData icon,
    required Color color,
    required Widget screen,
    Future<void> Function(Flashcard?)? onReturn,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: SizedBox(
        width: double.infinity,
        height: 54,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white, // 🔥 strong text
            textStyle: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
          ),
          icon: Icon(icon, color: Colors.white),
          label: Text(text),
          onPressed: () async {
            final result = await Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => screen),
            );
            if (onReturn != null) {
              await onReturn(result as Flashcard?);
            }
          },
        ),
      ),
    );
  }
}

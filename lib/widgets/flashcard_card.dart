import 'package:flutter/material.dart';
import '../models/flashcard.dart';
import '../utils/app_colors.dart';

class FlashcardCard extends StatelessWidget {
  final Flashcard flashcard;
  final bool showAnswer;

  const FlashcardCard({
    super.key,
    required this.flashcard,
    required this.showAnswer,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 300),
      child: Container(
        key: ValueKey(showAnswer),
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: Text(
            showAnswer ? flashcard.answer : flashcard.question,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 22,
              height: 1.4,
              fontWeight: FontWeight.w600,
              color: AppColors.textPrimary,
            ),
          ),
        ),
      ),
    );
  }
}

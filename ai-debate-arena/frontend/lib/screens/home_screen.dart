import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../services/ai_provider.dart';
import '../widgets/ai_response_card.dart';
import '../widgets/question_input.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              const Color(0xFF1E1E2C),
              const Color(0xFF121212),
            ],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                // Header
                Text(
                  "AI Debate Arena",
                  style: GoogleFonts.outfit(
                    fontSize: 42,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
                ),
                Text(
                  "Ask one question, hear from five AI minds",
                  style: GoogleFonts.inter(
                    fontSize: 16,
                    color: Colors.white70,
                  ),
                ),
                const SizedBox(height: 40),

                // Input Section
                Consumer<AiProvider>(
                  builder: (context, provider, child) {
                    return ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 800),
                      child: QuestionInput(
                        isLoading: provider.isProcessing,
                        onSubmitted: (question) {
                          provider.askAll(question);
                        },
                      ),
                    );
                  },
                ),
                const SizedBox(height: 30),

                // Responses Grid
                Expanded(
                  child: Consumer<AiProvider>(
                    builder: (context, provider, child) {
                      return ListView( // Using ListView for vertical scrolling of cards on smaller screens
                        children: [
                           Wrap(
                             spacing: 16,
                             runSpacing: 16,
                             alignment: WrapAlignment.center,
                             children: provider.responses.map((response) {
                               return SizedBox(
                                 width: 350, // Fixed width for cards to look uniform
                                 child: AiResponseCard(response: response),
                               );
                             }).toList(),
                           ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

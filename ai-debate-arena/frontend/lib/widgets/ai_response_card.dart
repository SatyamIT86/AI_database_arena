import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/ai_response.dart';

class AiResponseCard extends StatelessWidget {
  final AiResponse response;

  const AiResponseCard({Key? key, required this.response}) : super(key: key);

  Color get _themeColor {
    switch (response.modelName) {
      case 'ChatGPT': return Colors.greenAccent;
      case 'Claude': return Colors.purpleAccent;
      case 'DeepSeek': return Colors.blueAccent;
      case 'Grok': return Colors.orangeAccent;
      case 'Gemini': return Colors.pinkAccent;
      default: return Colors.white;
    }
  }

  IconData get _icon {
    switch (response.modelName) {
      case 'ChatGPT': return Icons.smart_toy_outlined;
      case 'Claude': return Icons.psychology_outlined;
      case 'DeepSeek': return Icons.search;
      case 'Grok': return Icons.bolt;
      case 'Gemini': return Icons.diamond_outlined;
      default: return Icons.computer;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      color: Colors.grey[900],
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: _themeColor.withOpacity(0.3), width: 1),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.grey[900]!,
              Colors.grey[850]!,
            ],
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min, // Allow card to fit content
          children: [
            Row(
              children: [
                Icon(_icon, color: _themeColor),
                const SizedBox(width: 10),
                Text(
                  response.modelName,
                  style: GoogleFonts.outfit(
                    color: _themeColor,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Spacer(),
                if (response.isLoading)
                  SizedBox(
                    width: 16,
                    height: 16,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: _themeColor,
                    ),
                  )
                else if (response.isError)
                   const Icon(Icons.error_outline, color: Colors.red, size: 20)
                else
                   const Icon(Icons.check_circle_outline, color: Colors.green, size: 20),
              ],
            ),
            const Divider(color: Colors.white10),
            const SizedBox(height: 8),
             if (response.isLoading && response.content.isEmpty)
              Text(
                "Thinking...",
                style: TextStyle(color: Colors.white54, fontStyle: FontStyle.italic),
              ).animate(onPlay: (c) => c.repeat()).fade(duration: 1000.ms)
            else if (response.isError)
              Text(
                response.errorMessage ?? "Unknown error",
                style: GoogleFonts.roboto(color: Colors.redAccent),
              )
            else
               SelectableText(
                 response.content,
                 style: GoogleFonts.roboto(color: Colors.white, height: 1.5, fontSize: 15),
               ).animate().fadeIn(duration: 500.ms),
          ],
        ),
      ),
    ).animate().scale(duration: 300.ms, curve: Curves.easeOutBack);
  }
}

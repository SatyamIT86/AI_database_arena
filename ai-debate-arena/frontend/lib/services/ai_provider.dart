import 'package:flutter/foundation.dart';
import '../models/ai_response.dart';
import 'api_service.dart';

class AiProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<AiResponse> _responses = [
    AiResponse(modelName: 'ChatGPT'),
    AiResponse(modelName: 'Claude'),
    AiResponse(modelName: 'DeepSeek'),
    AiResponse(modelName: 'Grok'),
    AiResponse(modelName: 'Gemini'),
  ];

  bool _isProcessing = false;

  List<AiResponse> get responses => _responses;
  bool get isProcessing => _isProcessing;

  void askAll(String question) {
    _isProcessing = true;
    // Reset responses to loading state
    _responses = [
      AiResponse(modelName: 'ChatGPT', isLoading: true),
      AiResponse(modelName: 'Claude', isLoading: true), // Initially all can show loading or wait signal
      AiResponse(modelName: 'DeepSeek', isLoading: true),
      AiResponse(modelName: 'Grok', isLoading: true),
      AiResponse(modelName: 'Gemini', isLoading: true),
    ];
    notifyListeners();

    _apiService.askAllAis(question).listen(
      (updatedResponse) {
        final index = _responses.indexWhere((r) => r.modelName == updatedResponse.modelName);
        if (index != -1) {
          _responses[index] = updatedResponse;
          notifyListeners();
        }
      },
      onError: (error) {
        debugPrint("Stream error: $error");
        _isProcessing = false;
        notifyListeners();
      },
      onDone: () {
        _isProcessing = false;
        notifyListeners();
      },
    );
  }
}

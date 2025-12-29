class AiResponse {
  final String modelName;
  final String content;
  final bool isLoading;
  final bool isError;
  final String? errorMessage;
  final DateTime timestamp;

  AiResponse({
    required this.modelName,
    this.content = '',
    this.isLoading = true,
    this.isError = false,
    this.errorMessage,
    DateTime? timestamp,
  }) : timestamp = timestamp ?? DateTime.now();

  AiResponse copyWith({
    String? content,
    bool? isLoading,
    bool? isError,
    String? errorMessage,
  }) {
    return AiResponse(
      modelName: this.modelName,
      content: content ?? this.content,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      errorMessage: errorMessage ?? this.errorMessage,
      timestamp: this.timestamp,
    );
  }
}

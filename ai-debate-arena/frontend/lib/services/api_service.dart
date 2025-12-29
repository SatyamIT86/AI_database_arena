import 'dart:async';
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:flutter/foundation.dart';
import '../models/ai_response.dart';

class ApiService {
  static const String _baseUrl = 'http://localhost:3000/api';

  Stream<AiResponse> askAllAis(String question) async* {
    final client = http.Client();
    final request = http.Request('POST', Uri.parse('$_baseUrl/ask-all-ais'));
    request.headers['Content-Type'] = 'application/json';
    request.body = jsonEncode({'question': question});

    try {
      final response = await client.send(request);

      if (response.statusCode != 200) {
        throw Exception('Failed to connect to AI backend');
      }

      await for (final chunk in response.stream.transform(utf8.decoder)) {
        // SSE sends messages like "data: {...}\n\n"
        // We might get multiple lines in one chunk or broken lines
        // A robust parser buffers lines. For simplicity, we split by double newline
        // or process line by line if we assume standard SSE format.
        
        // Simple SSE parsing logic:
        final lines = chunk.split('\n');
        for (final line in lines) {
          if (line.startsWith('data: ')) {
             final jsonStr = line.substring(6);
             if (jsonStr.isEmpty) continue;
             try {
               final data = jsonDecode(jsonStr);
               yield _parseEvent(data);
             } catch (e) {
               debugPrint('Error parsing SSE data: $e');
             }
          }
        }
      }
    } catch (e) {
      debugPrint('API Error: $e');
      // Yield an error state if possible, or just rethrow
      rethrow;
    } finally {
      client.close();
    }
  }

  AiResponse _parseEvent(Map<String, dynamic> data) {
    // data structure expected: { model: 'Name', status: 'thinking'|'done'|'error', response: '...', error: '...' }
    final model = data['model'] as String;
    final status = data['status'] as String;
    
    if (status == 'thinking') {
      return AiResponse(modelName: model, isLoading: true);
    } else if (status == 'error') {
      return AiResponse(
        modelName: model, 
        isLoading: false, 
        isError: true, 
        errorMessage: data['error']
      );
    } else {
      return AiResponse(
        modelName: model, 
        isLoading: false, 
        content: data['response'] ?? '',
      );
    }
  }
}

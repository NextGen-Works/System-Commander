import 'dart:convert';
import 'package:http/http.dart' as http;

class LMStudioSettings {
  String endpoint;
  String model;
  double temperature;
  int maxTokens;

  LMStudioSettings({
    this.endpoint = 'http://localhost:1234/v1',
    this.model = '',
    this.temperature = 0.7,
    this.maxTokens = 500,
  });

  Map<String, dynamic> toMap() => {
        'endpoint': endpoint,
        'model': model,
        'temperature': temperature,
        'maxTokens': maxTokens,
      };

  factory LMStudioSettings.fromMap(Map<String, dynamic> map) => LMStudioSettings(
        endpoint: map['endpoint'] as String? ?? 'http://localhost:1234/v1',
        model: map['model'] as String? ?? '',
        temperature: (map['temperature'] as num?)?.toDouble() ?? 0.7,
        maxTokens: map['maxTokens'] as int? ?? 500,
      );
}

class LMStudioService {
  static const _chatEndpoint = '/chat/completions';
  static const _modelsEndpoint = '/models';

  LMStudioSettings settings;

  LMStudioService({LMStudioSettings? settings})
      : settings = settings ?? LMStudioSettings();

  String get _baseUrl => settings.endpoint.replaceAll(RegExp(r'/+$'), '');

  Future<bool> testConnection() async {
    try {
      final uri = Uri.parse('$_baseUrl$_modelsEndpoint');
      final response = await http.get(uri).timeout(const Duration(seconds: 10));
      return response.statusCode == 200;
    } catch (_) {
      return false;
    }
  }

  Future<List<String>> fetchAvailableModels() async {
    try {
      final uri = Uri.parse('$_baseUrl$_modelsEndpoint');
      final response = await http.get(uri).timeout(const Duration(seconds: 10));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final models = data['data'] as List<dynamic>? ?? [];
        return models
            .map((m) => (m as Map<String, dynamic>)['id'] as String? ?? '')
            .where((id) => id.isNotEmpty)
            .toList();
      }
      return [];
    } catch (_) {
      return [];
    }
  }

  Future<String> generateCommand({
    required String osName,
    required String osHint,
    required String userRequest,
  }) async {
    final systemPrompt = _buildSystemPrompt(osName, osHint);
    final userPrompt = _buildUserPrompt(userRequest);

    try {
      final uri = Uri.parse('$_baseUrl$_chatEndpoint');
      final response = await http
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: jsonEncode({
              'model': settings.model.isNotEmpty ? settings.model : null,
              'messages': [
                {'role': 'system', 'content': systemPrompt},
                {'role': 'user', 'content': userPrompt},
              ],
              'temperature': settings.temperature,
              'max_tokens': settings.maxTokens,
            }),
          )
          .timeout(const Duration(seconds: 30));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as Map<String, dynamic>;
        final choices = data['choices'] as List<dynamic>? ?? [];
        if (choices.isNotEmpty) {
          final message =
              choices[0]['message'] as Map<String, dynamic>? ?? {};
          return (message['content'] as String? ?? '').trim();
        }
        return 'Error: No response from model';
      } else {
        return 'Error: HTTP ${response.statusCode} - ${response.body}';
      }
    } catch (e) {
      return 'Error: $e';
    }
  }

  String _buildSystemPrompt(String osName, String osHint) {
    return 'You are a CLI command expert. Generate ONLY the command(s) needed to '
        'accomplish the user\'s task on $osName ($osHint). '
        'Output only the raw command, no markdown formatting, no backticks, '
        'no explanation. If multiple commands are needed, join them with &&. '
        'Be precise and use the correct syntax for this specific OS.';
  }

  String _buildUserPrompt(String request) {
    return 'Generate the CLI command to: $request';
  }
}

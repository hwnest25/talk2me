import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

/// One grammar or vocabulary suggestion.
typedef Tip = ({String category, String original, String suggested, String explanation, String pattern});

class FeedbackOffline implements Exception {}

class FeedbackUnusable implements Exception {}

/// Sends only the transcript and a compact profile summary; never audio (UC-F01 step 4).
class FeedbackApiClient {
  // shortcut: plain HTTP to the backend on this Mac, which only the iOS Simulator can reach; use HTTPS once deployed (SRS 3.9.4)
  static final url = Uri.parse('http://127.0.0.1:8000/feedback');

  Future<List<Tip>> analyse(
      {required String transcript, required String language, String? level, required String summary}) async {
    final http.Response response;
    try {
      response = await http
          .post(url,
              headers: {'Content-Type': 'application/json'},
              body: jsonEncode({
                'transcript': transcript,
                'target_language': language,
                'level': level,
                'profile_summary': summary,
              }))
          .timeout(const Duration(seconds: 30));
    } on SocketException {
      throw FeedbackOffline();
    } on http.ClientException {
      throw FeedbackOffline();
    } on TimeoutException {
      throw FeedbackUnusable();
    }
    if (response.statusCode != 200) throw FeedbackUnusable();
    return parseTips(utf8.decode(response.bodyBytes));
  }
}

/// Validates the backend's JSON (UC-F01 step 5); anything else is unusable.
List<Tip> parseTips(String body) {
  try {
    final json = jsonDecode(body) as Map<String, dynamic>;
    return [
      for (final category in ['grammar', 'vocabulary'])
        for (final t in json[category] as List)
          (
            category: category,
            original: t['original'] as String,
            suggested: t['suggested'] as String,
            explanation: t['explanation'] as String,
            pattern: t['pattern'] as String,
          )
    ];
  } catch (_) {
    throw FeedbackUnusable();
  }
}

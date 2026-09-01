import 'dart:convert';
import 'package:flutter_quill/flutter_quill.dart' as quill;

class RemarksParser {
  static bool isQuillJson(String text) {
    try {
      final decoded = jsonDecode(text);
      return decoded is List;
    } catch (_) {
      return false;
    }
  }

  static quill.Document? tryParseQuill(String text) {
    try {
      final decoded = jsonDecode(text);
      if (decoded is List) {
        return quill.Document.fromJson(decoded);
      }
    } catch (_) {}
    return null;
  }

  static bool isHtml(String text) {
    return text.contains("<") && text.contains(">");
  }
}

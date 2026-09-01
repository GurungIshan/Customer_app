import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';

class HtmlPreview extends StatelessWidget {
  final String htmlData;

  const HtmlPreview({super.key, required this.htmlData});

  static String _clean(String raw) {
    if (raw.trim().isEmpty) return '<p>No content</p>';

    var s = raw
        .replaceAll('&lt;', '<')
        .replaceAll('&gt;', '>')
        .replaceAll('\\"', '"')
        .replaceAll('\u0000', '')
        .replaceAll('\\n', '')
        .replaceAll('\\r', '')
        .replaceAll('&amp;', '&');

    if (!s.contains('<')) s = '<p>$s</p>';

    return s;
  }

  @override
  Widget build(BuildContext context) {
    final data = _clean(htmlData);

    return Scrollbar(
      thumbVisibility: true,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        physics: const ClampingScrollPhysics(), // no bounce fighting
        child: Html(
          data: data,
          shrinkWrap: true,
          style: {
            'body': Style(
              fontSize: FontSize(16),
              margin: Margins.zero,
              padding: HtmlPaddings.zero,
            ),
            'table': Style(
              width: Width(double.infinity),
              border: Border.all(color: Colors.grey),
            ),
            'td': Style(
              padding: HtmlPaddings.all(8),
              border: Border.all(color: Colors.grey),
            ),
            'th': Style(
              padding: HtmlPaddings.all(8),
              backgroundColor: Colors.grey.shade300,
              border: Border.all(color: Colors.grey),
            ),
            'img': Style(
              width: Width(double.infinity),
              height: Height.auto(),
              margin: Margins.symmetric(vertical: 10),
            ),
          },
          extensions: [
            TagExtension(
              tagsToExtend: {'img'},
              builder: (ctx) {
                final src = ctx.attributes['src'];
                if (src == null || src.isEmpty) return const SizedBox.shrink();

                if (src.startsWith('data:image')) {
                  try {
                    final bytes = base64Decode(src.split(',').last);
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      child: Image.memory(
                        bytes,
                        fit: BoxFit.contain,
            
                        gaplessPlayback: true,
                        errorBuilder: (_, __, ___) =>
                            const Text('Image failed to load'),
                      ),
                    );
                  } catch (e) {
                    debugPrint('Base64 decode error: $e');
                    return const Padding(
                      padding: EdgeInsets.symmetric(vertical: 10),
                      child: Text('Image could not be decoded'),
                    );
                  }
                }

                return Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Image.network(
                    src,
                    fit: BoxFit.contain,
                    // gaplessPlayback prevents the white-flash on rebuild.
                    gaplessPlayback: true,
                    loadingBuilder: (_, child, progress) => progress == null
                        ? child
                        : const Center(
                            child: CircularProgressIndicator(),
                          ),
                    errorBuilder: (_, __, ___) =>
                        const Text('Image failed to load'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

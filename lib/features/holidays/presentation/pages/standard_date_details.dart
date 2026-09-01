import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';
import 'package:nepali_utils/nepali_utils.dart';
import 'package:flutter_html/flutter_html.dart';

@RoutePage()
class StandardDateDetailsPage extends StatefulWidget {
  const StandardDateDetailsPage({
    super.key,
    required this.standardDateEntity,
    required this.color,
  });
  final StandardDateEntity standardDateEntity;
  final Color color;

  @override
  State<StandardDateDetailsPage> createState() =>
      _StandardDateDetailsPageState();
}

class _StandardDateDetailsPageState extends State<StandardDateDetailsPage> {
  late NepaliDateTime nepaliDate;
  @override
  void initState() {
    super.initState();
    final parts = widget.standardDateEntity.date.split('/');
    final year = int.parse(parts[0]);
    final month = int.parse(parts[1]);
    final day = int.parse(parts[2]);
    nepaliDate = NepaliDateTime(year, month, day);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "विवरण",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 2,
      ),
      body: Container(
        width: double.infinity,
        color: Colors.grey.shade100,
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Date container
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: widget.color,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            NepaliDateFormat.E(
                              Language.nepali,
                            ).format(nepaliDate),
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            NepaliNumberFormat(
                              language: Language.nepali,
                            ).format(nepaliDate.day),
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "${NepaliDateFormat.MMMM(Language.nepali).format(nepaliDate)} ${NepaliNumberFormat(language: Language.nepali).format(nepaliDate.year)}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(width: 16),

                    // Title section
                    Expanded(
                      child: Text(
                        widget.standardDateEntity.title,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                          height: 1.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 16),

            // Remarks section
            Expanded(
              child: Card(
                elevation: 1.5,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: SingleChildScrollView(
                    child: Html(
                      data: widget.standardDateEntity.remarks,
                      style: {
                        "p": Style(
                          fontSize: FontSize(16),
                          color: Colors.black87,
                          lineHeight: LineHeight.number(1.6),
                        ),
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

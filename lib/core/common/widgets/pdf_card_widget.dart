import 'package:flutter/material.dart';
import 'package:mero_din_app/core/common/widgets/generic_selection_card.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/core/utils/pdf_viewer.dart';

Widget pdfCardWidget(BuildContext context, String? value) {
  return genericSelectionCard(
    title: "PDF",
    child: GestureDetector(
      onTap: () {
        if (value != null) {
          openPdf("${ApiConstants.baseUrl}$value", context);
        } else {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(const SnackBar(content: Text("No PDF available.")));
        }
      },
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: Colors.blue.shade50,
        ),
        child: Center(child: Image.asset("assets/logos/pdf.png", height: 120)),
      ),
    ),
  );
}

Future<void> openPdf(String url, BuildContext context) async {
  // final uri = Uri.parse(url);
  // if (await canLaunchUrl(uri)) {
  //   await launchUrl(uri, mode: LaunchMode.externalApplication);
  // } else {
  //   ScaffoldMessenger.of(
  //     context,
  //   ).showSnackBar(const SnackBar(content: Text("Cannot open the PDF")));
  // }
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => PdfViewPage(url: url)),
  );
}

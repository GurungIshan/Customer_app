import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_bloc.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_event.dart';

void showPdfSelector(BuildContext context) {
  showModalBottomSheet(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: const Icon(Icons.picture_as_pdf),
              title: const Text("Select PDF Document"),
              onTap: () async {
                final result = await FilePicker.platform.pickFiles(
                  type: FileType.custom,
                  allowedExtensions: ['pdf'],
                );
                if (!context.mounted) return;
                if (result != null && result.files.single.path != null) {
                  final pdfPath = result.files.single.path!;
                  context.read<UploadBloc>().add(UploadPdfEvent(pdfPath));
                }
                Navigator.pop(context);
              },
            ),
          ],
        ),
      );
    },
  );
}

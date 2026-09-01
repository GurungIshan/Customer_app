import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/common/widgets/audio_selector_widget.dart';
import 'package:mero_din_app/core/common/widgets/image_source_selector_widget.dart';
import 'package:mero_din_app/core/common/widgets/pdf_selector_widget.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/features/notes/domain/entities/notes_entity.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_bloc.dart';
import 'package:mero_din_app/features/notes/presentation/bloc/notes_event.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_bloc.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_state.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

class BottomNotesForm extends StatefulWidget {
  final NotesEntity? data;
  final int teamInfoID;
  const BottomNotesForm({super.key, this.data, required this.teamInfoID});

  @override
  State<BottomNotesForm> createState() => _BottomNotesFormState();
}

class _BottomNotesFormState extends State<BottomNotesForm> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  final photoController = TextEditingController();
  final pdfController = TextEditingController();
  final voiceController = TextEditingController();
  TimeOfDay? _startTime;
  NepaliDateTime? selectedDate;

  int privacy = 1;

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      titleController.text = widget.data!.title;
      descriptionController.text = widget.data!.description;
      privacy = widget.data?.privacy ?? 0;
      photoController.text = widget.data?.photoLoc ?? "";
      pdfController.text = widget.data?.pdfLoc ?? "";
      voiceController.text = widget.data?.voiceDoc ?? "";

      if (widget.data!.remainderTime.isNotEmpty) {
        final parts = widget.data!.remainderTime.split(':');

        _startTime = TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
      }
      if (widget.data!.remainderDate.isNotEmpty) {
        final remainderDate = widget.data!.remainderDate;

        DateTime adDate = DateTime.parse(remainderDate);

        NepaliDateTime nepaliDate = NepaliDateTime.fromDateTime(adDate);

        selectedDate = nepaliDate;
      }
    }
  }

  Future<void> _pickTime(bool isStart) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _startTime = picked;
      });
    }
  }

  void _save() {
    if (titleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please enter title'),
        ),
      );
      return;
    }

    if (_startTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please select start and end time'),
        ),
      );
      return;
    }

    final nepaliDate = NepaliDateFormat(
      "yyyy-MM-dd",
      Language.english,
    ).format(selectedDate!);

    final startTimeFormatted =
        '${_startTime!.hour.toString().padLeft(2, '0')}:${_startTime!.minute.toString().padLeft(2, '0')}';

    final newNotes = NotesEntity(
      id: widget.data?.id ?? 0,
      title: titleController.text.trim(),

      photoLoc: photoController.text,
      pdfLoc: pdfController.text,
      voiceDoc: voiceController.text,
      description: descriptionController.text,
      remainderDate: nepaliDate,
      remainderTime: startTimeFormatted,
      privacy: privacy,
      updateKey: '',
      recordStatus: 0,
      teamInfoId: widget.teamInfoID,
    );

    if (widget.data == null) {
      context.read<NotesBloc>().add(AddNewNotes(newNotes));
    } else {
      context.read<NotesBloc>().add(UpdateNotes(newNotes));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.green,
        content: Text('Notes saved successfully'),
      ),
    );
    Navigator.pop(context);
  }

  Future<void> selectDate() async {
    final DateTime now = DateTime.now();

    final NepaliDateTime dateTime = now.toNepaliDateTime();
    final pickedDate = await showNepaliDatePicker(
      context: context,
      initialDate: dateTime,
      firstDate: NepaliDateTime(1970, 2, 5),
      lastDate: NepaliDateTime(2250, 11, 6),
      initialDatePickerMode: DatePickerMode.day,
    );
    if (pickedDate != null) {
      selectedDate = pickedDate;
    }
  }

  void _cancel() {
    // For example, close the current screen
    Navigator.of(context).pop();

    // Or reset some controllers if needed
    // titleController.clear();
    // descriptionController.clear();
  }

  @override
  void dispose() {
    super.dispose();
    titleController.dispose();
    descriptionController.dispose();
    photoController.dispose();
    pdfController.dispose();
    voiceController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: EdgeInsets.only(
        left: 20,
        right: 20,
        top: 20,
        bottom: MediaQuery.of(context).viewInsets.bottom + 20,
      ),
      child: BlocListener<UploadBloc, UploadState>(
        listener: (context, state) async {
          if (state is UploadLoading) {
            showDialog(
              context: context,
              barrierDismissible: false,
              builder: (context) => const AlertDialog(
                content: Row(
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(width: 16),
                    Text("Uploading image..."),
                  ],
                ),
              ),
            );
          } else if (state is UploadImageSuccess) {
            Navigator.of(context, rootNavigator: true).pop();
            setState(() {
              photoController.text = "${state.response.url}";
            });

            showDialog(
              context: context,
              builder: (context) => const AlertDialog(
                title: Text("Success"),
                content: Text("Image uploaded successfully!"),
              ),
            );
          } else if (state is UploadPdfSuccess) {
            Navigator.of(context, rootNavigator: true).pop();
            setState(() {
              pdfController.text = "${state.response.url}";
            });

            showDialog(
              context: context,
              builder: (context) => const AlertDialog(
                title: Text("Success"),
                content: Text("Pdf uploaded successfully!"),
              ),
            );
          } else if (state is UploadAudioSuccess) {
            Navigator.of(context, rootNavigator: true).pop();
            setState(() {
              voiceController.text = "${state.response.url}";
            });

            showDialog(
              context: context,
              builder: (context) => const AlertDialog(
                title: Text("Success"),
                content: Text("Audio uploaded successfully!"),
              ),
            );
          } else if (state is UploadFailure) {
            Navigator.of(context, rootNavigator: true).pop();

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text("Failed to add product: ${state.error}")),
            );
          }
        },
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Fixed heading
                Row(
                  children: [
                    Expanded(
                      child: Center(
                        child: Text(
                          "Note थप्नुहोस्",
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Colors.black87,
                          ),
                        ),
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        _cancel();
                      },
                      child: Icon(
                        Icons.cancel,
                        color: Color.fromARGB(255, 255, 71, 71),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ---------- NOTE TITLE ----------
                    Text(
                      "Note विषय",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color.fromARGB(255, 196, 194, 194),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: titleController,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 20),

                    // ---------- DESCRIPTION ----------
                    Text(
                      "Description",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color.fromARGB(255, 196, 194, 194),
                          width: 1,
                        ),
                      ),
                      child: TextField(
                        controller: descriptionController,
                        maxLines: 3,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 14),

                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'समय',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 6),
                          InkWell(
                            onTap: () => _pickTime(true),
                            child: InputDecorator(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 12,
                                ),
                                suffixIcon: const Icon(
                                  Icons.access_time,
                                  size: 20,
                                ),
                              ),
                              child: Text(
                                _startTime == null
                                    ? ""
                                    // 'समय चयन गर्नुहोस्'
                                    : _startTime!.format(context),
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Select Date',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 6),
                          InkWell(
                            onTap: () => selectDate(),
                            child: InputDecorator(
                              decoration: InputDecoration(
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                contentPadding: const EdgeInsets.symmetric(
                                  vertical: 8,
                                  horizontal: 12,
                                ),
                                suffixIcon: const Icon(
                                  Icons.access_time,
                                  size: 20,
                                ),
                              ),
                              child: Text(
                                selectedDate == null
                                    ? ""
                                    // 'समय चयन गर्नुहोस्'
                                    : selectedDate!.format("yyyy-MM-dd"),
                                style: const TextStyle(fontSize: 13),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Attachments",
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 12),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: const Color.fromARGB(255, 220, 220, 220),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.04),
                            blurRadius: 6,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          // IMAGE
                          UploadPreviewTile(
                            url: photoController.text.isEmpty
                                ? null
                                : photoController.text,
                            isImage: true,
                            icon: Icons.image,
                            onUpload: () => showImageSourceSelector(context),
                          ),

                          // PDF
                          UploadPreviewTile(
                            url: pdfController.text.isEmpty
                                ? null
                                : pdfController.text,
                            isImage: false,
                            icon: Icons.picture_as_pdf,
                            onUpload: () => showPdfSelector(context),
                          ),

                          // AUDIO
                          UploadPreviewTile(
                            url: voiceController.text.isEmpty
                                ? null
                                : voiceController.text,
                            isImage: false,
                            icon: Icons.audiotrack,
                            onUpload: () => showAudioSourceSelector(context),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),
                // Save Button
                Row(
                  children: [
                    // ---------- SAVE / UPDATE ----------
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.save_rounded, size: 20),
                        label: Text(
                          widget.data == null
                              ? 'सुरक्षित गर्नुहोस्'
                              : 'अद्यावधिक गर्नुहोस्',
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: const Color.fromARGB(
                            255,
                            55,
                            74,
                            150,
                          ),
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                        onPressed: _save,
                      ),
                    ),

                    const SizedBox(width: 12),

                    // ---------- CANCEL ----------
                    Expanded(
                      child: ElevatedButton.icon(
                        icon: const Icon(Icons.cancel, size: 20),
                        label: const Text(
                          "Cancel",
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        style: ElevatedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          backgroundColor: Colors.red,
                          foregroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 2,
                        ),
                        onPressed: _cancel,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final TextEditingController controller;
  final String title;
  final int maxLines;

  const CustomTextField({
    super.key,
    required this.controller,
    required this.title,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        const SizedBox(height: 6),
        TextField(
          controller: controller,
          maxLines: maxLines,
          decoration: InputDecoration(
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 12,
              vertical: 12,
            ),
            // hintText: '$title',
            filled: true,
            fillColor: Colors.grey[200], // soft grey background
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none, // no border
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none, // no border
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none, // no border
            ),
          ),
          style: const TextStyle(fontSize: 15),
        ),
      ],
    );
  }
}

class UploadPreviewTile extends StatelessWidget {
  final String? url;
  final double size;
  final IconData icon;
  final VoidCallback onUpload;
  final bool isImage;

  const UploadPreviewTile({
    super.key,
    required this.url,
    required this.onUpload,
    this.size = 60,
    this.icon = Icons.insert_drive_file,
    this.isImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),
            color: Colors.grey.shade200,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: _buildPreview(),
          ),
        ),

        const SizedBox(width: 12),

        ElevatedButton(onPressed: onUpload, child: const Text("Upload")),
      ],
    );
  }

  Widget _buildPreview() {
    if (url == null || url!.isEmpty) {
      return Icon(icon, size: 30, color: Colors.grey);
    }

    if (isImage) {
      return CachedNetworkImage(
        imageUrl: "${ApiConstants.baseUrl}${url!}",
        fit: BoxFit.cover,
        placeholder: (c, u) =>
            const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        errorWidget: (c, u, e) => Icon(icon, color: Colors.grey),
      );
    }

    return Icon(icon, size: 40, color: Colors.redAccent);
  }
}

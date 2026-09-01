import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mero_din_app/core/common/widgets/audio_selector_widget.dart';
import 'package:mero_din_app/core/common/widgets/image_source_selector_widget.dart';
import 'package:mero_din_app/core/common/widgets/pdf_selector_widget.dart';
import 'package:mero_din_app/features/event/domain/entities/event_entity.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_event.dart';
import 'package:mero_din_app/features/meeting/presentation/pages/add_meeting_form.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_bloc.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_state.dart';
import 'package:nepali_utils/nepali_utils.dart';
import '../bloc/event_bloc.dart';

class BottomEventForm extends StatefulWidget {
  final NepaliDateTime selectedDate;
  final int teamInfoId;
  final EventEntity? data;

  const BottomEventForm({
    super.key,
    required this.selectedDate,
    this.teamInfoId = 0,
    this.data,
  });

  @override
  State<BottomEventForm> createState() => _BottomEventFormState();
}

class _BottomEventFormState extends State<BottomEventForm> {
  final titleController = TextEditingController();
  final locationController = TextEditingController();
  final organizerController = TextEditingController();
  final organizerContactController = TextEditingController();
  final customLocationController = TextEditingController();
  final recomendController = TextEditingController();
  final recomendByContactController = TextEditingController();
  final photoController = TextEditingController();
  final pdfController = TextEditingController();
  final voiceController = TextEditingController();
  final latitudeController = TextEditingController();
  final longitudeController = TextEditingController();
  final otherGuestController = TextEditingController();
  // final imageController = TextEditingController();

  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  int visibility = 1;
  int priority = 3;
  int invited = 1;
  int dropdown = 1;
  int guestType = 1;
  int workstatus = 1;

  final guestTypeData = [
    {"id": 1, "text": "बैठक"},
    {"id": 2, "text": "भेटघाट"},
  ];

  final workStatusData = [
    {"WorkStatusInfoID": 1, "StatusName": "सुरु नगरेको", "StatusCode": "0x1"},
    {"WorkStatusInfoID": 2, "StatusName": "सुरु भयो", "StatusCode": "0x2"},
    {"WorkStatusInfoID": 3, "StatusName": "सकियो", "StatusCode": "0x3"},
    {"WorkStatusInfoID": 5, "StatusName": "पछी गर्ने", "StatusCode": "0x5"},
  ];
  final priorityData = [
    {"id": 1, "text": "अत्यन्त_जरूरी"},
    {"id": 2, "text": "जरूरी"},
    {"id": 3, "text": "सामान्य"},
  ];

  final invitedData = [
    {"id": 1, "text": "सहभागी"},
    {"id": 2, "text": "अतिथि"},
    {"id": 3, "text": "विशेष अतिथि"},
    {"id": 4, "text": "प्रमुख अतिथि"},
  ];
  final DropdownData = [
    {"id": 1, "text": "a"},
    {"id": 2, "text": "b"},
    {"id": 3, "text": "c"},
    {"id": 4, "text": "d"},
  ];

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      titleController.text = widget.data!.title;
      locationController.text = widget.data!.eventLocation;
      organizerController.text = widget.data!.organizerName;
      organizerContactController.text = widget.data!.organizerContactNo;
      customLocationController.text = widget.data!.customLocation;
      recomendController.text = widget.data!.customRecomend;
      photoController.text = widget.data!.photoLoc;
      pdfController.text = widget.data!.pdfLoc;
      voiceController.text = widget.data!.voiceDoc;
      latitudeController.text = widget.data!.latitude.toString();
      longitudeController.text = widget.data!.longitude.toString();
      recomendByContactController.text = widget.data!.recomendByContactNo
          .toString();
      otherGuestController.text = widget.data!.otherGuest.toString();

      if (widget.data!.eventTime.isNotEmpty) {
        final parts = widget.data!.eventTime.split(':');
        // if (parts.length == 2) {
        _startTime = TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
        // }
      }

      if (widget.data!.eventEndTime.isNotEmpty) {
        final parts = widget.data!.eventEndTime.split(':');
        // if (parts.length == 2) {
        _endTime = TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
        // }
      }
      priority = widget.data!.priority;
      workstatus = widget.data!.workStatusID;
      guestType = widget.data!.guestTypeID;
      //

      visibility = 1;
    }
  }

  Future<void> _pickTime(bool isStart) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        if (isStart) {
          _startTime = picked;
        } else {
          _endTime = picked;
        }
      });
    }
  }

  void _save() {
    if (titleController.text.trim().isEmpty) {
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(
      //     backgroundColor: Colors.red,
      //     content: Text('Please enter title'),
      //   ),
      // );
      Fluttertoast.showToast(
        msg: "Please Enter Title",
        backgroundColor: Colors.red,
        gravity: ToastGravity.TOP,
      );
      return;
    }

    if (_startTime == null || _endTime == null) {
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(
      //     backgroundColor: Colors.red,
      //     content: Text('Please select start and end time'),
      //   ),
      // );
      Fluttertoast.showToast(
        msg: "Please select start and end time",
        backgroundColor: Colors.red,
        gravity: ToastGravity.TOP,
      );
      return;
    }

    final englishDate = NepaliDateFormat(
      "yyyy-MM-dd",
      Language.english,
    ).format(widget.selectedDate);

    final startTimeFormatted =
        '${_startTime!.hour.toString().padLeft(2, '0')}:${_startTime!.minute.toString().padLeft(2, '0')}';
    final endTimeFormatted =
        '${_endTime!.hour.toString().padLeft(2, '0')}:${_endTime!.minute.toString().padLeft(2, '0')}';

    final newEvent = EventEntity(
      id: widget.data?.id ?? 0,
      title: titleController.text.trim(),
      eventDate: englishDate,
      eventTime: startTimeFormatted,
      eventEndTime: endTimeFormatted,
      eventLocation: locationController.text,
      latitude: double.tryParse(latitudeController.text) ?? 0.0,
      longitude: double.tryParse(longitudeController.text) ?? 0.0,
      photoLoc: photoController.text,
      pdfLoc: pdfController.text,
      voiceDoc: voiceController.text,
      priority: priority,
      workStatusID: workstatus,
      eventManagerId: 0,
      customLocation: customLocationController.text,
      customRecomend: recomendController.text,
      recomendByContactNo: recomendByContactController.text,
      organizerName: organizerController.text,
      organizerContactNo: organizerContactController.text,
      otherGuest: otherGuestController.text,
      guestTypeID: guestType,
      teamInfoId: widget.teamInfoId,
    );

    if (widget.data == null) {
      context.read<EventBloc>().add(AddNewEvent(newEvent));
    } else {
      context.read<EventBloc>().add(UpdateEvent(newEvent));
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        backgroundColor: Colors.green,
        content: Text('Event saved successfully'),
      ),
    );
    Navigator.pop(context);
  }

  void _cancel() {
    // For example, close the current screen
    Navigator.of(context).pop();

    // Or reset some controllers if needed
    // titleController.clear();
    // descriptionController.clear();
  }

  @override
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
    );

    Widget inputBox({required Widget child}) => Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFE0E0E0)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );

    return FractionallySizedBox(
      heightFactor: 0.55, // 👈 covers ~half screen
      child: Padding(
        padding: EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: MediaQuery.of(context).viewInsets.bottom + 16,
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
                      Text("Uploading..."),
                    ],
                  ),
                ),
              );
            } else if (state is UploadImageSuccess) {
              Navigator.of(context, rootNavigator: true).pop();
              setState(() => photoController.text = state.response.url!);
            } else if (state is UploadPdfSuccess) {
              Navigator.of(context, rootNavigator: true).pop();
              setState(() => pdfController.text = state.response.url!);
            } else if (state is UploadAudioSuccess) {
              Navigator.of(context, rootNavigator: true).pop();
              setState(() => voiceController.text = state.response.url!);
            } else if (state is UploadFailure) {
              Navigator.of(context, rootNavigator: true).pop();
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.error)));
            }
          },
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ---------- HEADER ----------
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(width: 4),
                      Text(
                        "कार्यक्रम थप्नुहोस्",
                        style: theme.textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: const Color(0xFF256C3E),
                        ),
                      ),
                      IconButton(
                        onPressed: _cancel,
                        icon: const Icon(
                          Icons.cancel,
                          color: Color.fromARGB(255, 255, 71, 71),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // ---------- TITLE ----------
                  label("कार्यक्रमको विषय"),
                  inputBox(
                    child: TextField(
                      controller: titleController,
                      decoration: const InputDecoration(
                        hintText: "कार्यक्रमको विषय लेख्नुहोस्",
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // ---------- REFERRED ----------
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            label("मार्फत / असमर्थ"),
                            inputBox(
                              child: TextField(
                                controller: recomendController,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            label("सम्पर्क नम्बर"),
                            inputBox(
                              child: TextField(
                                controller: recomendByContactController,
                                decoration: const InputDecoration(
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),

                  // ---------- TIME ----------
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            label("सुरु हुने समय"),
                            InkWell(
                              onTap: () => _pickTime(true),
                              child: inputBox(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 14,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        _startTime == null
                                            ? "समय चयन गर्नुहोस्"
                                            : _startTime!.format(context),
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: _startTime == null
                                              ? Colors.grey.shade600
                                              : Colors.black87,
                                        ),
                                      ),
                                      Icon(
                                        Icons.access_time,
                                        color: Colors.grey.shade600,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            label("सकिने समय"),
                            InkWell(
                              onTap: () => _pickTime(false),
                              child: inputBox(
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 14,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        _endTime == null
                                            ? "समय चयन गर्नुहोस्"
                                            : _endTime!.format(context),
                                        style: TextStyle(
                                          fontSize: 15,
                                          color: _endTime == null
                                              ? Colors.grey.shade600
                                              : Colors.black87,
                                        ),
                                      ),
                                      Icon(
                                        Icons.access_time,
                                        color: Colors.grey.shade600,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),

                  // ---------- DROPDOWNS ----------
                  label("प्राथमिकता"),
                  inputBox(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: DropdownButtonFormField<int>(
                        value: priority,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                        ),
                        items: priorityData.map((e) {
                          return DropdownMenuItem<int>(
                            value: e['id'] as int,
                            child: Text(e['text'] as String),
                          );
                        }).toList(),
                        onChanged: (v) => setState(() => priority = v!),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // ---------- LOCATION ----------
                  label("कार्यक्रमको स्थल"),
                  inputBox(
                    child: TextField(
                      controller: customLocationController,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),

                  // ---------- DESCRIPTION ----------
                  label("अन्य अतिथि / कैफियत"),
                  inputBox(
                    child: TextField(
                      controller: otherGuestController,
                      maxLines: 4,
                      decoration: const InputDecoration(
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 14,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // ---------- UPLOAD ----------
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
                            UploadPreviewTile(
                              url: photoController.text.isEmpty
                                  ? null
                                  : photoController.text,
                              isImage: true,
                              icon: Icons.image,
                              onUpload: () => showImageSourceSelector(context),
                            ),
                            UploadPreviewTile(
                              url: pdfController.text.isEmpty
                                  ? null
                                  : pdfController.text,
                              icon: Icons.picture_as_pdf,
                              onUpload: () => showPdfSelector(context),
                            ),
                            UploadPreviewTile(
                              url: voiceController.text.isEmpty
                                  ? null
                                  : voiceController.text,
                              icon: Icons.audiotrack,
                              onUpload: () => showAudioSourceSelector(context),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // ---------- SAVE ----------
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.save_rounded),
                      label: const Text(
                        "कार्यक्रम सुरक्षित गर्नुहोस्",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2E7D32),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        elevation: 3,
                      ),
                      onPressed: _save,
                    ),
                  ),
                  const SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

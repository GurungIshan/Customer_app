import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:mero_din_app/core/common/widgets/audio_selector_widget.dart';
import 'package:mero_din_app/core/common/widgets/image_source_selector_widget.dart';
import 'package:mero_din_app/core/common/widgets/pdf_selector_widget.dart';
import 'package:mero_din_app/core/constants/api_constants.dart';
import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';
import 'package:mero_din_app/features/meeting/presentation/bloc/meeting_bloc.dart';
import 'package:mero_din_app/features/meeting/presentation/bloc/meeting_event.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_bloc.dart';
import 'package:mero_din_app/features/upload/presentation/bloc/upload_image_state.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

class BottomMeetingForm extends StatefulWidget {
  final NepaliDateTime selectedDate;
  final int teamInfoId;
  final MeetingEntity? data;

  const BottomMeetingForm({
    super.key,
    required this.selectedDate,
    this.teamInfoId = 0,
    this.data,
  });

  @override
  State<BottomMeetingForm> createState() => _BottomMeetingFormState();
}

class _BottomMeetingFormState extends State<BottomMeetingForm> {
  // int? selectedSituationId;
  // int? selectedMeetingType;

  final List<MeetingType> meetingTypes = [
    MeetingType(id: 1, name: "DailyMeet"),
    MeetingType(id: 2, name: "आमन्त्रित"),
    MeetingType(id: 3, name: "भावी"),
  ];
  final List<MeetingType> moduleTypes = [
    MeetingType(id: 1, name: "बैठक"),
    MeetingType(id: 2, name: "भेटघाट"),
  ];

  final List<Workstatus> workstatus = [
    Workstatus(id: 1, name: 'सुरु भयो'),
    Workstatus(id: 2, name: 'सुरु भएको छैन'),
    Workstatus(id: 3, name: 'समाप्त भयो'),
    Workstatus(id: 4, name: 'पछि गर्ने'),
  ];

  final List<Location> locations = [
    Location(id: 1, name: 'a'),
    Location(id: 2, name: 'b'),
    Location(id: 3, name: 'c'),
  ];
  int meetingTypeID = 1;
  int moduleID = 1;
  int workStatusID = 1;
  int locationID = 1;
  final titleController = TextEditingController();

  //
  // final titleController = TextEditingcontroller();
  final offMetPurController = TextEditingController();
  final nameController = TextEditingController();
  final orgNameController = TextEditingController();
  final contactController = TextEditingController();
  final addressController = TextEditingController();
  final emailController = TextEditingController();

  final meetingTimeController = TextEditingController();
  final latitudeController = TextEditingController();
  final longitudeController = TextEditingController();
  final customLocationController = TextEditingController();
  final remarksController = TextEditingController();
  final customRecomendController = TextEditingController();
  final recomendPhoneController = TextEditingController();

  final companyNameConController = TextEditingController();
  final personDesigController = TextEditingController();
  final noOfPerConController = TextEditingController();
  final meetingEndTimeConController = TextEditingController();

  final imagePathController = TextEditingController();
  final pdfPathController = TextEditingController();
  final voicePathController = TextEditingController();

  TimeOfDay? _startTime;
  TimeOfDay? _endTime;
  int visibility = 1;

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
    // if (titleController.text.trim().isEmpty) {
    //   ScaffoldMessenger.of(
    //     context,
    //   ).showSnackBar(const SnackBar(content: Text('Please enter title')));
    //   return;
    // }
    if (_startTime == null || _endTime == null) {
      // ScaffoldMessenger.of(context).showSnackBar(
      //   const SnackBar(content: Text('Please select start and end time')),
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

    final newMeeting = MeetingEntity(
      id: widget.data?.id ?? 0,

      latitude: double.tryParse(latitudeController.text) ?? 0.0,
      longitude: double.tryParse(longitudeController.text) ?? 0.0,

      workStatusID: workStatusID,

      customLocation: customLocationController.text,
      customRecomend: customRecomendController.text,
      recomendByContactNo: recomendPhoneController.text,
      organizerName: orgNameController.text,

      teamInfoId: widget.teamInfoId,
      meetingTitle: titleController.text,
      photo: imagePathController.text,
      pdf: pdfPathController.text,
      workStatusName: "",
      workStatusColor: '',
      meetingDate: englishDate,
      startTime: startTimeFormatted,
      endTime: endTimeFormatted,
      companyName: companyNameConController.text,
      meetingType: meetingTypeID,
      meetingTypeName: "",
      locationName: "",
      locationID: locationID,
      moduleID: moduleID,
      moduleName: '',
      offMeetingPurpose: offMetPurController.text,
      remarks: remarksController.text,
      personName: nameController.text,
      personEmail: emailController.text,
      personPhone: contactController.text,
      personAddress: addressController.text,
      personDesignation: personDesigController.text,
      noOfPersons: int.parse(noOfPerConController.text),
      recommendedBy: 0,
      // int.parse(remarksLocController.text) ?? 0,
      recommendedByNamee: "",
      recommendedByAddress: '',
      recommendedByPhone: '',
      createdByName: '',
      createdDate: '',
      createdByPhoto: '',
      lastModifiedByName: '',
      lastModifiedDate: '',
      lastModifiedPhoto: '',
      voiceDoc: voicePathController.text,
    );

    if (widget.data == null) {
      context.read<MeetingBloc>().add(AddNewMeeting(newMeeting));
    } else {
      context.read<MeetingBloc>().add(UpdateMeeting(newMeeting));
    }

    // ScaffoldMessenger.of(context).showSnackBar(
    //   const SnackBar(
    //     backgroundColor: Colors.green,
    //     content: Text('Meeting saved successfully'),
    //   ),
    // );
    Navigator.pop(context);
  }

  void _cancel() {
    Navigator.of(context).pop();
  }

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      final data = widget.data!;

      titleController.text = data.meetingTitle;
      orgNameController.text = data.organizerName;
      companyNameConController.text = data.companyName;
      offMetPurController.text = data.offMeetingPurpose;
      customLocationController.text = data.customLocation ?? '';
      remarksController.text = data.remarks ?? '';
      personDesigController.text = data.personDesignation ?? '';
      noOfPerConController.text = data.noOfPersons.toString();
      latitudeController.text = data.latitude.toString();
      longitudeController.text = data.longitude.toString();
      nameController.text = data.personName ?? '';
      contactController.text = data.personPhone ?? "";
      emailController.text = data.personEmail ?? '';
      addressController.text = data.personAddress ?? '';
      customRecomendController.text = data.customRecomend ?? '';
      recomendPhoneController.text = data.recomendByContactNo ?? '';
      imagePathController.text = data.photo ?? '';
      pdfPathController.text = data.pdf ?? "";
      voicePathController.text = data.voiceDoc ?? "";
      // Dropdown selections (based on IDs)
      workStatusID = data.workStatusID;
      meetingTypeID = data.meetingType;
      locationID = data.locationID;
      moduleID = data.moduleID;

      // Convert time string to TimeOfDay (if available)
      if (data.startTime.isNotEmpty) {
        final parts = data.startTime.split(':');
        _startTime = TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
      }

      if (data.endTime.isNotEmpty) {
        final parts = data.endTime.split(':');
        _endTime = TimeOfDay(
          hour: int.parse(parts[0]),
          minute: int.parse(parts[1]),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );

    Widget uiBox(Widget child) => Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );

    return FractionallySizedBox(
      heightFactor: 0.55,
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
                      Text("Uploading image..."),
                    ],
                  ),
                ),
              );
            } else if (state is UploadImageSuccess) {
              Navigator.of(context, rootNavigator: true).pop();
              setState(() {
                imagePathController.text = "${state.response.url}";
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
                pdfPathController.text = "${state.response.url}";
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
                voicePathController.text = "${state.response.url}";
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
                SnackBar(
                  content: Text("Failed to add product: ${state.error}"),
                ),
              );
            }
          },
          child: SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Container(width: 4),
                      Text(
                        "नयाँ भेटघाट थप्नुहोस्",
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF256C3E),
                          fontSize: 20,
                        ),
                      ),
                      IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.cancel,
                          color: Color.fromARGB(255, 225, 39, 39),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Selection
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "चयन",
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 255, 255, 255),
                          borderRadius: BorderRadius.circular(8),

                          border: Border.all(
                            color: const Color.fromARGB(255, 196, 194, 194),
                            width: 1,
                          ),
                        ),
                        child: DropdownButton<int>(
                          value: moduleID,
                          isExpanded: true,
                          underline: const SizedBox(),
                          hint: const Text("Select Module Type"),
                          items: moduleTypes.map((type) {
                            return DropdownMenuItem<int>(
                              value: type.id,
                              child: Text(type.name),
                            );
                          }).toList(),
                          onChanged: (value) {
                            setState(() {
                              moduleID = value ?? 1;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "नाम",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 255, 255, 255),
                          borderRadius: BorderRadius.circular(8),

                          border: Border.all(
                            color: const Color.fromARGB(255, 196, 194, 194),
                            width: 1,
                          ),
                        ),
                        child: TextField(
                          controller: nameController,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                          decoration: const InputDecoration(
                            hintStyle: TextStyle(
                              color: Color.fromARGB(255, 255, 255, 255),
                              fontSize: 14,
                            ),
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
                  const SizedBox(height: 20),

                  // Contact Row
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "संपर्क नम्बर",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: TextField(
                                controller: contactController,
                                keyboardType: TextInputType.phone,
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
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "ठेगाना",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: TextField(
                                controller: addressController,
                                decoration: const InputDecoration(
                                  // hintText: "ठेगाना लेख्नुहोस्",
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
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "इमेल",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: TextField(
                                controller: emailController,
                                keyboardType: TextInputType.emailAddress,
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
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      // Empty space below "संपर्क नम्बर"
                      const Expanded(child: SizedBox()),
                      const SizedBox(width: 12),

                      // "पद" field
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            const Text(
                              "पद",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: TextField(
                                controller: personDesigController,
                                decoration: const InputDecoration(
                                  // hintText: "पद लेख्नुहोस्",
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
                      ),
                      const SizedBox(width: 12),

                      // "अतिथि संख्या" field
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "अतिथि संख्या",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: TextField(
                                controller: noOfPerConController,
                                keyboardType: TextInputType.number,
                                decoration: const InputDecoration(
                                  // hintText: "संख्या लेख्नुहोस्",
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
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // Time pickers
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'सुरु हुने समय',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            InkWell(
                              onTap: () => _pickTime(true),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ),
                                  borderRadius: BorderRadius.circular(8),

                                  border: Border.all(
                                    color: const Color.fromARGB(
                                      255,
                                      196,
                                      194,
                                      194,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _startTime == null
                                          ? ''
                                          // 'समय चयन गर्नुहोस्'
                                          : _startTime!.format(context),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Color.fromARGB(221, 60, 60, 60),
                                      ),
                                    ),
                                    const Icon(
                                      Icons.access_time,
                                      color: Colors.grey,
                                    ),
                                  ],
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
                            const Text(
                              'सकिने समय',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            InkWell(
                              onTap: () => _pickTime(false),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16,
                                  vertical: 16,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color.fromARGB(
                                    255,
                                    255,
                                    255,
                                    255,
                                  ),
                                  borderRadius: BorderRadius.circular(8),

                                  border: Border.all(
                                    color: const Color.fromARGB(
                                      255,
                                      196,
                                      194,
                                      194,
                                    ),
                                    width: 1,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      _endTime == null
                                          ? ''
                                          //  'समय चयन गर्नुहोस्'
                                          : _endTime!.format(context),
                                      style: const TextStyle(
                                        fontSize: 16,
                                        color: Color.fromARGB(221, 68, 68, 68),
                                      ),
                                    ),
                                    const Icon(
                                      Icons.access_time,
                                      color: Colors.grey,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Title",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Container(
                        decoration: BoxDecoration(
                          color: const Color.fromARGB(255, 255, 255, 255),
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
                            hintStyle: TextStyle(
                              color: Color.fromARGB(255, 101, 101, 101),
                              fontSize: 14,
                            ),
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
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      // मार्फत / माध्यम field
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "मार्फत / माध्यम",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: TextField(
                                controller: customRecomendController,
                                decoration: InputDecoration(
                                  // hintText: "मार्फत लेख्नुहोस्",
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
                      ),

                      const SizedBox(width: 12),

                      // सम्पर्क नं (मार्फत) field
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "सम्पर्क नं (मार्फत)",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: TextField(
                                controller: recomendPhoneController,
                                keyboardType: TextInputType.phone,
                                decoration: InputDecoration(
                                  // hintText: "सम्पर्क नम्बर लेख्नुहोस्",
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
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  // Dropdowns
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'स्थिति',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: DropdownButton<int>(
                                value: workStatusID,
                                isExpanded: true,
                                underline: const SizedBox(),
                                // hint: const Text("Select Situation"),
                                items: workstatus.map((situation) {
                                  return DropdownMenuItem<int>(
                                    value: situation.id,
                                    child: Text(situation.name),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    workStatusID = value ?? 1;
                                  });
                                },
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
                            const Text(
                              'बैठक प्रकार',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            // const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: DropdownButton<int>(
                                value: meetingTypeID,
                                isExpanded: true,
                                underline: const SizedBox(),
                                // hint: const Text("Select Meeting Type"),
                                items: meetingTypes.map((type) {
                                  return DropdownMenuItem<int>(
                                    value: type.id,
                                    child: Text(type.name),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    meetingTypeID = value ?? 1;
                                  });
                                },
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
                            const Text(
                              'स्थान',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                              ),
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: DropdownButton<int>(
                                value: locationID,
                                isExpanded: true,
                                underline: const SizedBox(),
                                // hint: const Text("Select Location"),
                                items: locations.map((location) {
                                  return DropdownMenuItem<int>(
                                    value: location.id,
                                    child: Text(location.name),
                                  );
                                }).toList(),
                                onChanged: (value) {
                                  setState(() {
                                    locationID = value ?? 1;
                                  });
                                },
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      // Custom Location field
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Custom Location",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),

                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: TextField(
                                controller: customLocationController,
                                decoration: InputDecoration(
                                  // hintText: "स्थान लेख्नुहोस्",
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
                      ),

                      const SizedBox(width: 12),

                      // कैफियत field
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Remarks",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color.fromARGB(255, 255, 255, 255),
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(
                                  color: const Color.fromARGB(
                                    255,
                                    196,
                                    194,
                                    194,
                                  ),
                                  width: 1,
                                ),
                              ),
                              child: TextField(
                                maxLines: 1,
                                controller: remarksController,
                                decoration: InputDecoration(
                                  // hintText: "कैफियत लेख्नुहोस्",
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
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      //for image
                      UploadPreviewTile(
                        url: imagePathController.text.isEmpty
                            ? null
                            : imagePathController.text,
                        isImage: true,
                        icon: Icons.image,
                        onUpload: () => showImageSourceSelector(context),
                      ),

                      // PDF
                      UploadPreviewTile(
                        url: pdfPathController.text.isEmpty
                            ? null
                            : pdfPathController.text,
                        isImage: false,
                        icon: Icons.picture_as_pdf,
                        onUpload: () => showPdfSelector(context),
                      ),
                      // AUDIO
                      UploadPreviewTile(
                        url: voicePathController.text.isEmpty
                            ? null
                            : voicePathController.text,
                        isImage: false,
                        icon: Icons.audiotrack,
                        onUpload: () => showAudioSourceSelector(context),
                      ),
                    ],
                  ),

                  // const SizedBox(height: 20),
                  const SizedBox(height: 20),
                  // Buttons
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.save_rounded),
                          label: const Text('बैठक सेभ गर्नुहोस्'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: const Color.fromARGB(
                              255,
                              47,
                              160,
                              68,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: _save,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.cancel, size: 20),
                          label: const Text('Cancel'),
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            backgroundColor: const Color.fromARGB(
                              255,
                              236,
                              44,
                              44,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: _cancel,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MeetingType {
  final int id;
  final String name;

  MeetingType({required this.id, required this.name});
}

class Workstatus {
  final int id;
  final String name;

  Workstatus({required this.id, required this.name});
}

class Location {
  final int id;
  final String name;

  Location({required this.id, required this.name});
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

    // If image show actual image
    if (isImage) {
      return CachedNetworkImage(
        imageUrl: "${ApiConstants.baseUrl}${url!}",
        fit: BoxFit.cover,
        placeholder: (c, u) =>
            const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        errorWidget: (c, u, e) => Icon(icon, color: Colors.grey),
      );
    }

    // PDF or AUDIO just show icon
    return Icon(icon, size: 40, color: Colors.redAccent);
  }
}

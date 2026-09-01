import 'package:flutter/material.dart';
import 'package:mero_din_app/features/schedule/domain/entities/get_schedule_entity.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import '../../domain/entities/schedule_entity.dart';
import '../bloc/schedule_bloc.dart';
import '../bloc/schedule_event.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BottomScheduleForm extends StatefulWidget {
  final NepaliDateTime selectedDate;
  final int scheduleInfoId;
  final GetScheduleEntity? data;
  final int teamInfoId;
  const BottomScheduleForm({
    super.key,
    required this.selectedDate,
    this.scheduleInfoId = 0,
    this.data,
    required this.teamInfoId,
  });
  @override
  State<BottomScheduleForm> createState() => _BottomScheduleFormState();
}

class _BottomScheduleFormState extends State<BottomScheduleForm> {
  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      titleController.text = widget.data!.title ?? '';
      descriptionController.text = widget.data!.description ?? '';

      final parts = widget.data!.scheduleTime.split(':');
      _startTime = TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );

      widget.data!.endTime.split(':');
      _endTime = TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );
      visibility = widget.data!.visibility ?? 1;
    }
  }

  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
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

  void _save() async {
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
          content: Text('Please select start'),
        ),
      );
      return;
    }

    // format values
    final englishDate = NepaliDateFormat(
      "yyyy-MM-dd",
      Language.english,
    ).format(widget.selectedDate);
    final startTimeFormatted =
        '${_startTime!.hour.toString().padLeft(2, '0')}:${_startTime!.minute.toString().padLeft(2, '0')}';
    final endTimeFormatted = _endTime == null
        ? '12:00:00'
        : '${_endTime!.hour.toString().padLeft(2, '0')}:${_endTime!.minute.toString().padLeft(2, '0')}';

    final newSchedule = ScheduleEntity(
      id: widget.data?.id ?? 0,

      title: titleController.text.trim(),
      scheduleDate: englishDate,
      scheduleTime: startTimeFormatted,
      guest: 'Default Guest',
      priority: 1,

      endTime: endTimeFormatted,
      description: descriptionController.text.trim(),
      visibility: visibility,
      teamInfoId: widget.teamInfoId,
    );

    if (widget.data == null) {
      context.read<ScheduleBloc>().add(AddNewSchedule(newSchedule));
    } else {
      context.read<ScheduleBloc>().add(UpdateSchedule(newSchedule));
    }

    Navigator.pop(context);
  }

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
        border: Border.all(color: const Color(0xFFE0E0E0), width: 1),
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

    return Padding(
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ---------- Main Heading ----------
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(width: 4),
                  Center(
                    child: Text(
                      widget.data == null
                          ? "नयाँ तालिका थप्नुहोस्"
                          : "तालिका अपडेट गर्नुहोस्",
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: const Color(0xFF256C3E),
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(
                      Icons.cancel,
                      color: Color.fromARGB(255, 255, 71, 71),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // ---------- Schedule Title ----------
              label("तालिकाको शीर्षक"),
              inputBox(
                child: TextField(
                  controller: titleController,
                  decoration: const InputDecoration(
                    hintText: "तालिकाको शीर्षक लेख्नुहोस्",
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // ---------- Schedule Time ----------
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Start Time
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        label("सुरू समय"),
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

                  // End Time
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        label("समाप्ति समय"),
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

              // Description
              label("विवरण"),
              inputBox(
                child: TextField(
                  maxLines: 3,
                  controller: descriptionController,
                  decoration: const InputDecoration(
                    hintText: "तालिकाको विवरण लेख्नुहोस्",
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 14,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 22),

              // ---------- Visibility ----------
              label("तालिका दृश्यता"),
              inputBox(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                  child: DropdownButtonFormField<int>(
                    value: visibility,
                    decoration: const InputDecoration(border: InputBorder.none),
                    items: const [
                      DropdownMenuItem(
                        value: 1,
                        child: Text('सबै प्रयोगकर्तालाई देखाउने'),
                      ),
                      DropdownMenuItem(
                        value: 0,
                        child: Text('केवल एड्मिनलाई देखाउने'),
                      ),
                    ],
                    onChanged: (val) => setState(() => visibility = val!),
                  ),
                ),
              ),
              const SizedBox(height: 30),

              // ---------- Save / Update Button ----------
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.save_rounded),
                  label: Text(
                    widget.data == null
                        ? 'तालिका सुरक्षित गर्नुहोस्'
                        : 'तालिका अपडेट गर्नुहोस्',
                    style: const TextStyle(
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
    );
  }
}

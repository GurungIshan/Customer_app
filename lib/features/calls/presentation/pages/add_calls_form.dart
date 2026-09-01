import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/features/calls/domain/entities/call_log_entity.dart';
import 'package:mero_din_app/features/calls/presentation/bloc/call_log_bloc.dart';
import 'package:mero_din_app/features/calls/presentation/bloc/call_log_event.dart';
import 'package:mero_din_app/features/phoneCallLogs/domain/entities/call_log_entity.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';

import 'dart:io';

class BottomCallsForm extends StatefulWidget {
  final NepaliDateTime selectedDate;
  final CallLogEntity? data;
  final int teamInfoId;

  const BottomCallsForm({
    super.key,
    required this.selectedDate,
    this.data,
    required this.teamInfoId,
  });

  @override
  State<BottomCallsForm> createState() => _BottomCallsFormState();
}

class _BottomCallsFormState extends State<BottomCallsForm> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final purposeController = TextEditingController();

  TimeOfDay? _callTime;

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _callTime = picked;
      });
    }
  }

  void _save() async {
    if (phoneController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please enter title'),
        ),
      );
      return;
    }
    if (_callTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          backgroundColor: Colors.red,
          content: Text('Please select time'),
        ),
      );
      return;
    }

    // format values
    final englishDate = NepaliDateFormat(
      "yyyy-MM-dd",
      Language.english,
    ).format(widget.selectedDate);
    final selectedTime =
        '${_callTime!.hour.toString().padLeft(2, '0')}:${_callTime!.minute.toString().padLeft(2, '0')}';

    final callLogData = CallLogEntity(
      id: widget.data?.id ?? 0,

      phoneNo: phoneController.text,
      name: nameController.text,
      address: widget.data?.address ?? '',
      callDate: englishDate,
      callTime: selectedTime,
      callRecieveBy: 1,
      callReceivedByName: "",
      purpose: purposeController.text,
      createdByName: "",
      createdDate: '',
      createdByPhoto: '',
      lastModifiedByName: '',
      lastModifiedDate: '',
      lastModifiedPhoto: '',
      teamInfoId: widget.teamInfoId,
    );
    if (widget.data == null) {
      context.read<CallLogBloc>().add(AddNewCallLog(callLogData));
    } else {
      context.read<CallLogBloc>().add(UpdateCallLog(callLogData));
    }

    Navigator.pop(context);
  }

  void _cancel() {
    Navigator.of(context).pop();
  }

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      nameController.text = widget.data!.name ?? '';
      phoneController.text = widget.data!.phoneNo ?? '';
      purposeController.text = widget.data!.purpose ?? '';

      final parts = widget.data!.callTime.split(':');

      _callTime = TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );
      // }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 4.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 15,
          fontWeight: FontWeight.w600,
          color: Colors.black87,
        ),
      ),
    );

    Widget inputBox({required Widget child}) => Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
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
              /// Close icon
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.cancel,
                    color: Color.fromARGB(255, 255, 71, 71),
                  ),
                ),
              ),

              /// Phone logs
              if (Platform.isAndroid)
                Align(
                  alignment: Alignment.centerLeft,
                  child: OutlinedButton(
                    onPressed: () async {
                      final selectedCall = await context.router
                          .push<PhoneCallLogEntity>(const PhoneCallLogRoute());

                      if (selectedCall != null) {
                        nameController.text = selectedCall.name ?? "";
                        phoneController.text = selectedCall.number;
                        _callTime = TimeOfDay.fromDateTime(
                          selectedCall.timestamp,
                        );
                      }
                    },
                    child: const Text("Phone Logs"),
                  ),
                ),

              const SizedBox(height: 24),

              /// Title
              Center(
                child: Text(
                  "नयाँ Call थप्नुहोस्",
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// Name
              label("नाम"),
              inputBox(
                child: TextField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    hintText: "नाम लेख्नुहोस्",
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              /// Phone Number
              label("सम्पर्क नम्बर"),
              inputBox(
                child: TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    hintText: "98XXXXXXXX",
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              /// Time
              label("समय"),
              InkWell(
                onTap: _pickTime,
                borderRadius: BorderRadius.circular(16),
                child: inputBox(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _callTime == null
                              ? "समय चयन गर्नुहोस्"
                              : _callTime!.format(context),
                          style: TextStyle(
                            fontSize: 16,
                            color: _callTime == null
                                ? Colors.grey.shade600
                                : Colors.black87,
                          ),
                        ),
                        Icon(Icons.access_time, color: Colors.grey.shade600),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              /// Purpose
              label("उद्देश्य"),
              inputBox(
                child: TextField(
                  controller: purposeController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    hintText: "उद्देश्य लेख्नुहोस्",
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 28),

              /// Buttons
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add_call),
                      label: const Text('नयाँ थप्नुहोस्'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: const Color.fromARGB(255, 47, 160, 68),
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
                      label: const Text('रद्द गर्नुहोस्'),
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        backgroundColor: const Color.fromARGB(255, 236, 44, 44),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      onPressed: _cancel,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

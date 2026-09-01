import 'dart:io';

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_bloc.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_event.dart';
import 'package:mero_din_app/features/phoneCallLogs/domain/entities/call_log_entity.dart';

import 'package:nepali_date_picker/nepali_date_picker.dart';

class BottomRemainderForm extends StatefulWidget {
  final NepaliDateTime selectedDate;
  final RemainderInfoEntity? data;
  final int teamInfoId;

  const BottomRemainderForm({
    super.key,
    required this.selectedDate,
    this.data,
    required this.teamInfoId,
  });

  @override
  State<BottomRemainderForm> createState() => _BottomRemainderFormState();
}

class _BottomRemainderFormState extends State<BottomRemainderForm> {
  final nameController = TextEditingController();
  final phoneController = TextEditingController();
  final descriptionController = TextEditingController();

  TimeOfDay? _remainderTime;

  Future<void> _pickTime() async {
    final picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );
    if (picked != null) {
      setState(() {
        _remainderTime = picked;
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
    if (_remainderTime == null) {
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
        '${_remainderTime!.hour.toString().padLeft(2, '0')}:${_remainderTime!.minute.toString().padLeft(2, '0')}';

    final remainderInfoData = RemainderInfoEntity(
      id: widget.data?.id ?? 0,

      phoneNo: phoneController.text,

      teamInfoId: widget.teamInfoId,
      description: descriptionController.text,
      remindDate: englishDate,
      remindTime: selectedTime,
      personName: nameController.text,
      photoLoc: '',
      pdfLoc: '',
      voiceDoc: '',
    );
    if (widget.data == null) {
      context.read<RemainderInfoBloc>().add(
        AddNewRemainderInfo(remainderInfoData),
      );
    } else {
      context.read<RemainderInfoBloc>().add(
        UpdateRemainderInfo(remainderInfoData),
      );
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
      nameController.text = widget.data!.personName ?? '';
      phoneController.text = widget.data!.phoneNo ?? '';
      descriptionController.text = widget.data!.description ?? '';

      final parts = widget.data!.remindTime.split(':');

      _remainderTime = TimeOfDay(
        hour: int.parse(parts[0]),
        minute: int.parse(parts[1]),
      );
      // }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    // Nepali label
    Widget label(String text) => Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Align(
        alignment: Alignment.centerLeft, // Align to start (left)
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
        left: 20,
        right: 20,
        top: 16,
        bottom: MediaQuery.of(context).viewInsets.bottom + 16,
      ),
      child: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              /// Close icon
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.cancel_rounded,
                    color: Color.fromARGB(255, 255, 34, 34),
                    size: 30,
                  ),
                ),
              ),

              /// Phone Logs (Android)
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
                        _remainderTime = TimeOfDay.fromDateTime(
                          selectedCall.timestamp,
                        );
                      }
                    },
                    child: const Text("Phone Logs"),
                  ),
                ),

              const SizedBox(height: 12),

              /// Title
              Text(
                "नयाँ Remainder थप्नुहोस्",
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                ),
              ),

              const SizedBox(height: 20),

              /// Person Name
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
              label("फोन नम्बर"),
              inputBox(
                child: TextField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    hintText: "९८XXXXXXXX",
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
                          _remainderTime == null
                              ? "समय चयन गर्नुहोस्"
                              : _remainderTime!.format(context),
                          style: TextStyle(
                            fontSize: 16,
                            color: _remainderTime == null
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

              /// Description
              label("विवरण"),
              inputBox(
                child: TextField(
                  controller: descriptionController,
                  maxLines: 2,
                  decoration: const InputDecoration(
                    hintText: "Remainder विवरण लेख्नुहोस्",
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 14,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

              /// Buttons 
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      icon: const Icon(Icons.add_call),
                      label: widget.data != null
                          ? const Text('अपडेट गर्नुहोस्')
                          : const Text('नयाँ थप्नुहोस्'),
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

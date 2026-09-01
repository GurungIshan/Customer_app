import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart' as quill;
import 'package:mero_din_app/features/taskmanager/domain/entities/priority_entity.dart';
import 'package:mero_din_app/features/taskmanager/domain/entities/task_entity.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import 'package:nepali_utils/nepali_utils.dart';
// import 'package:flutter_html/style.dart';

class TaskCard extends StatelessWidget {
  final TaskEntity task;
  final List<PriorityEntity> priority;
  final Function(TaskEntity)? onEdit;
  final Function(int)? onDelete;
  final VoidCallback? onTap;

  const TaskCard({
    super.key,
    required this.task,
    required this.priority,
    this.onEdit,
    this.onDelete,
    this.onTap,
  });

  PriorityEntity get _taskPriority => priority.firstWhere(
    (p) => p.key == task.priority,
    orElse: () => PriorityEntity(key: 0, value: "Unknown"),
  );

  Color get _priorityColor {
    switch (_taskPriority.value.toLowerCase()) {
      case "high":
        return const Color.fromARGB(255, 245, 109, 99);
      case "medium":
        return Colors.orange;
      case "low":
        return const Color.fromARGB(255, 66, 172, 70);
      case "urgent":
        return const Color.fromARGB(255, 232, 51, 51);
      case "critical":
        return const Color.fromARGB(255, 141, 0, 0);

      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(8),
      child: Card(
        elevation: 1,
        margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 46,
                    height: 46,
                    decoration: BoxDecoration(
                      color: _priorityColor,
                      shape: BoxShape.circle,
                    ),
                    alignment: Alignment.center,
                    child: Text(
                      _taskPriority.value,
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                      textAlign: TextAlign.center,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Builder(
                    builder: (context) {
                      final rawStatus = getTaskTimeStatusBS(
                        task.startDate,
                        task.duration,
                      );

                      Color bgColor;
                      Color textColor;

                      if (rawStatus.contains("to go")) {
                        bgColor = Colors.orange.withOpacity(0.12);
                        textColor = Colors.orange;
                      } else if (rawStatus.contains("left")) {
                        bgColor = Colors.green.withOpacity(0.12);
                        textColor = Colors.green;
                      } else {
                        bgColor = Colors.red.withOpacity(0.12);
                        textColor = Colors.red;
                      }

                      String numberText = "";
                      String labelText = "";

                      if (rawStatus.contains("to go")) {
                        final number =
                            int.tryParse(rawStatus.split(' ')[0]) ?? 0;
                        numberText = "$number ${number == 1 ? "day" : "days"}";
                        labelText = "to go";
                      } else if (rawStatus.contains("left")) {
                        final number =
                            int.tryParse(rawStatus.split(' ')[0]) ?? 0;
                        numberText = "$number ${number == 1 ? "day" : "days"}";
                        labelText = "left";
                      } else {
                        numberText = "Done";
                        labelText = "";
                      }

                      return Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: bgColor,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              numberText,
                              style: TextStyle(
                                fontSize: 13,
                                color: textColor,
                                fontWeight: FontWeight.w600,
                              ),
                              textAlign: TextAlign.center,
                            ),
                            if (labelText.isNotEmpty)
                              Text(
                                labelText,
                                style: TextStyle(
                                  fontSize: 10,
                                  color: textColor,
                                  fontWeight: FontWeight.w500,
                                ),
                                textAlign: TextAlign.center,
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(width: 12),

              /// Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Task title
                    Text(
                      task.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// Start Date & Duration
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(6),
                        border: Border.all(
                          color: Colors.grey.shade300,
                          width: 0.8,
                        ),
                      ),
                      child: Row(
                        children: [
                          /// Start Date
                          Expanded(
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.calendar_today,
                                  size: 14,
                                  color: Colors.black54,
                                ),
                                const SizedBox(width: 6),
                                Expanded(
                                  child: Text(
                                    task.startDate.isNotEmpty
                                        ? task.startDate
                                        : "No date",
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: Colors.black54,
                                    ),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(width: 10),

                          /// Divider
                          Container(
                            width: 1,
                            height: 14,
                            color: Colors.grey.shade300,
                          ),

                          const SizedBox(width: 10),

                          /// Duration
                          Row(
                            children: [
                              const Icon(
                                Icons.timer_outlined,
                                size: 14,
                                color: Colors.black,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                "${task.duration} ${task.duration == 1 ? "day" : "days"}",
                                style: const TextStyle(
                                  fontSize: 13,
                                  color: Colors.black54,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 10),

                    /// Remarks & Priority label
                    Row(
                      children: [
                        Expanded(child: _buildRemarks(task.remarks)),
                        const SizedBox(width: 8),
                      ],
                    ),
                  ],
                ),
              ),

              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == "edit") {
                    onEdit?.call(task);
                  } else if (value == "delete") {
                    onDelete?.call(task.id);
                  }
                },
                itemBuilder: (context) => [
                  const PopupMenuItem(
                    value: "edit",
                    child: Row(
                      children: [
                        Icon(Icons.edit, size: 14),
                        SizedBox(width: 8),
                        Text("Edit"),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: "delete",
                    child: Row(
                      children: [
                        Icon(Icons.delete, size: 14, color: Colors.red),
                        SizedBox(width: 8),
                        Text("Delete"),
                      ],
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

NepaliDateTime parseNepaliDate(String bs) {
  if (bs.isEmpty) throw FormatException("Empty date");

  // Convert / → -
  String clean = bs.replaceAll('/', '-');

  final parts = clean.split('-');

  if (parts.length != 3) {
    throw FormatException("Invalid Nepali date format: $bs");
  }

  final year = int.parse(parts[0]);
  final month = int.parse(parts[1]);
  final day = int.parse(parts[2]);

  return NepaliDateTime(year, month, day);
}

int getDaysDifferenceBS(String bsStart) {
  final bsDate = parseNepaliDate(bsStart);
  final adStart = bsDate.toDateTime(); // convert B.S → A.D
  final todayAD = DateTime.now();

  return adStart.difference(todayAD).inDays;
}

String getTaskTimeStatusBS(String startDateBS, int duration) {
  if (startDateBS.isEmpty) return "";

  try {
    final diff = getDaysDifferenceBS(startDateBS);

    if (diff > 0) {
      return "$diff d to go";
    } else {
      final passed = -diff;
      final left = duration - passed;

      if (left > 0) {
        return "$left d left";
      } else {
        return "Done";
      }
    }
  } catch (e) {
    return "Invalid date";
  }
}

Widget _buildRemarks(String remarks) {
  if (remarks.trim().isEmpty) {
    return const Text("Remarks: No remarks", style: TextStyle(fontSize: 13));
  }

  /// 1. Try Quill JSON
  try {
    final decoded = jsonDecode(remarks);

    if (decoded is List) {
      final doc = quill.Document.fromJson(decoded);

      final controller = quill.QuillController(
        document: doc,
        selection: const TextSelection.collapsed(offset: 0),
        readOnly: true,
      );

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Remarks:",
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w500,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 4),
          quill.QuillEditor.basic(controller: controller),
        ],
      );
    }
  } catch (_) {}

  /// 2. HTML fallback
  if (remarks.contains("<") && remarks.contains(">")) {
    return Html(data: "<b>Remarks:</b> $remarks");
  }

  /// 3. Plain text
  return Text("Remarks: $remarks");
}

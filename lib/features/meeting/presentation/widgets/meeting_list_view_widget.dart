import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';
import 'package:mero_din_app/features/meeting/presentation/widgets/custom_popup_meeting_widget.dart';

class MeetingListViewWidget extends StatelessWidget {
  const MeetingListViewWidget({
    super.key,
    required this.selectedEvents,
    required this.teamInfoID,
  });

  final List<MeetingEntity> selectedEvents;
  final int teamInfoID;

  @override
  Widget build(BuildContext context) {
    final priorityData = [
      {"id": 1, "text": "अत्यन्त_जरूरी"},
      {"id": 2, "text": "जरूरी"},
      {"id": 3, "text": "सामान्य"},
    ];
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: selectedEvents.length,
      itemBuilder: (context, index) {
        final s = selectedEvents[index];
        // final priorityText = priorityData
        //     .firstWhere(
        //       (p) => p["id"] == s.priority,
        //       orElse: () => {"text": "अज्ञात"},
        //     )["text"]
        //     .toString();
        return GestureDetector(
          onTap: () {
            context.router.push(MeetingDetailRoute(meetingEntity: s));
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.15),
                  blurRadius: 6,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: Colors.blue.shade100,
                            child: Text(
                              '${index + 1}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.blue,
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(
                              s.meetingTitle,
                              style: const TextStyle(
                                fontSize: 17,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    CustomMeetingPopMenu(data: s, teamInfoID: teamInfoID),
                  ],
                ),
                const SizedBox(height: 6),

                // const Divider(height: 1, color: Colors.grey),
                // const SizedBox(height: 10),

                // Manager and Status
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Row(
                    //   children: [
                    //     const Icon(
                    //       Icons.manage_accounts,
                    //       size: 16,
                    //       color: Colors.teal,
                    //     ),
                    //     const SizedBox(width: 4),
                    //     Text(
                    //       "व्यवस्थापक: ${s.ma}",
                    //       style: const TextStyle(
                    //         fontSize: 14,
                    //         color: Colors.black87,
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        s.workStatusName,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Location
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Colors.deepOrange,
                    ),
                    const SizedBox(width: 4),
                    Expanded(
                      child: Text(
                        "कार्यक्रम स्थल: ${s.customLocation}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 8),

                // Priority and Time
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Container(
                    //   padding: const EdgeInsets.symmetric(
                    //     horizontal: 10,
                    //     vertical: 4,
                    //   ),
                    //   decoration: BoxDecoration(
                    //     color: s.priority == 1
                    //         ? Colors.red.shade50
                    //         : s.priority == 2
                    //         ? Colors.orange.shade50
                    //         : Colors.green.shade50,
                    //     borderRadius: BorderRadius.circular(8),
                    //     border: Border.all(
                    //       color: s.priority == 1
                    //           ? const Color.fromARGB(255, 223, 70, 70)
                    //           : s.priority == 2
                    //           ? const Color.fromARGB(255, 234, 166, 64)
                    //           : Colors.green.shade300,
                    //       width: 0.8,
                    //     ),
                    //   ),
                    //   child: Text(
                    //     s.priority == 1
                    //         ? "High Priority"
                    //         : s.priority == 2
                    //         ? "Medium Priority"
                    //         : "Low Priority",
                    //     style: TextStyle(
                    //       fontSize: 13,
                    //       color: s.priority == 1
                    //           ? Colors.red
                    //           : s.priority == 2
                    //           ? Colors.orange
                    //           : Colors.green,
                    //       fontWeight: FontWeight.w600,
                    //     ),
                    //   ),
                    // ),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          size: 16,
                          color: Colors.blueGrey,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          'सुरू: ${formatTime(s.startTime)}',
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black87,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // Created by
                Row(
                  children: [
                    const Icon(
                      Icons.person_outline,
                      size: 16,
                      color: Colors.lightGreen,
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        "Created by: ${s.createdByName}",
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black54,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

String formatTime(String time24) {
  try {
    // Parse 24-hour format string like "17:00:00"
    final dateTime = DateFormat("HH:mm:ss").parse(time24);
    // Convert to 12-hour format with AM/PM
    return DateFormat("hh:mm a").format(dateTime);
  } catch (e) {
    // If parsing fails, just return the original text
    return time24;
  }
}

import 'package:flutter/material.dart';

import 'package:intl/intl.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/widgets/custom_popup_remainder_info_widget.dart';
import 'package:url_launcher/url_launcher.dart';

class RemainderInfoListViewWidget extends StatefulWidget {
  const RemainderInfoListViewWidget({
    super.key,
    required this.selectedEvents,
    required this.teamInfoID,
  });

  final List<RemainderInfoEntity> selectedEvents;
  final int teamInfoID;

  @override
  State<RemainderInfoListViewWidget> createState() =>
      _RemainderInfoListViewWidgetState();
}

class _RemainderInfoListViewWidgetState
    extends State<RemainderInfoListViewWidget> {
  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(scheme: 'tel', path: phoneNumber);
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    } else {
      print('Could not launch $phoneNumber');
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: widget.selectedEvents.length,
      itemBuilder: (context, index) {
        final s = widget.selectedEvents[index];

        return GestureDetector(
          onTap: () {
            _makePhoneCall(s.phoneNo);
          },
          child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.15),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleAvatar(
                            radius: 18,
                            backgroundColor: Colors.blue.shade50,
                            child: Text(
                              '${index + 1}',
                              style: TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Colors.blue.shade700,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              "Phone: ${s.phoneNo}",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.blue.shade800,
                              ),
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                    CustomRemainderInfosPopMenu(
                      data: s,
                      teamInfoID: widget.teamInfoID,
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                const Divider(height: 1, color: Colors.grey, thickness: 0.5),
                const SizedBox(height: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        "Name: ${s.personName}",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: Colors.black87,
                          height: 1.4,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        "Phone: ${s.phoneNo}",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromARGB(255, 79, 170, 84),
                          height: 1.4,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 8),
                      child: Text(
                        "Time: ${s.remindTime}",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromARGB(255, 165, 84, 3),
                          height: 1.4,
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 0),
                      child: Text(
                        "Description: ${s.description}",
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w500,
                          color: const Color.fromARGB(255, 0, 0, 0),
                          height: 1.4,
                        ),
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

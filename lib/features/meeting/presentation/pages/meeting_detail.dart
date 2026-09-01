import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:mero_din_app/core/common/widgets/audio_card_widget.dart';
import 'package:mero_din_app/core/common/widgets/pdf_card_widget.dart';
import 'package:mero_din_app/core/common/widgets/photo_card_widget.dart';

import 'package:mero_din_app/features/meeting/domain/entities/meeting_entity.dart';
import 'package:nepali_utils/nepali_utils.dart';

@RoutePage()
class MeetingDetailPage extends StatefulWidget {
  const MeetingDetailPage({super.key, required this.meetingEntity});
  final MeetingEntity meetingEntity;

  @override
  State<MeetingDetailPage> createState() => _MeetingDetailPageState();
}

class _MeetingDetailPageState extends State<MeetingDetailPage> {
  late NepaliDateTime nepaliDate;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Meeting Details",
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      body: Container(
        width: double.infinity,
        padding: EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Meeting Title
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.blue.shade50, Colors.grey.shade100],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  widget.meetingEntity.meetingTitle,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 20,
                    color: Colors.black87,
                    height: 1.3,
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Meeting Date & Time
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.blue.shade100.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.blue.shade100),
                ),
                child: Column(
                  children: [
                    Text(
                      "मिति ${widget.meetingEntity.meetingDate}",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.blue.shade800,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "${widget.meetingEntity.startTime} बजे देखी ${widget.meetingEntity.endTime} सम्म",
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                        color: Colors.blue.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Meeting Details
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Column(
                      children: [
                        DetailItemWidgets(
                          value: widget.meetingEntity.workStatusName,
                          name: 'स्थीति',
                          color: Colors.green.shade800,
                        ),
                        Divider(thickness: 1),
                        DetailItemWidgets(
                          value: widget.meetingEntity.customLocation,
                          name: 'स्थल',
                          color: Colors.purple.shade800,
                        ),
                        Divider(thickness: 1),
                        DetailItemWidgets(
                          value: widget.meetingEntity.customRecomend,
                          name: 'मार्फत/असमर्थ',
                          color: Colors.red.shade800,
                        ),
                        Divider(thickness: 1),
                        DetailItemWidgets(
                          value: widget.meetingEntity.recomendByContactNo,
                          name: 'सम्पर्क न.\n(मार्फत)',
                          color: Colors.teal.shade800,
                        ),
                        Divider(thickness: 1),
                        DetailItemWidgets(
                          value: widget.meetingEntity.organizerName,
                          name: 'आयोजक',
                          color: Colors.indigo.shade800,
                        ),
                        Divider(thickness: 1),
                        DetailItemWidgets(
                          value: widget.meetingEntity.meetingTypeName,
                          name: 'बैठक प्रकार',
                          color: Colors.brown.shade800,
                        ),
                        Divider(thickness: 1),
                        DetailItemWidgets(
                          value: widget.meetingEntity.locationName,
                          name: 'स्थान',
                          color: Colors.deepPurple.shade800,
                        ),
                        Divider(thickness: 1),
                        DetailItemWidgets(
                          value: widget.meetingEntity.remarks,
                          name: 'Remarks',
                          color: Colors.purple.shade800,
                        ),
                        Divider(thickness: 1),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: 20),

              // Media Files
              photoCardWidget(context, widget.meetingEntity.photo),
              SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: pdfCardWidget(context, widget.meetingEntity.pdf),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: audioCardWidget(
                      context,
                      widget.meetingEntity.voiceDoc,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 20),

              // Entry Details
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.grey.shade50, Colors.grey.shade100],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'प्रविष्टि विवरण',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                        color: Colors.black87,
                      ),
                    ),
                    SizedBox(height: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "Created By: ",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                widget.meetingEntity.createdByName,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 6),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Created At: ",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(
                                text: widget.meetingEntity.createdDate,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Divider(thickness: 1, color: Colors.grey.shade400),
                    SizedBox(height: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              "Modified By: ",
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: Colors.black87,
                              ),
                            ),
                            Expanded(
                              child: Text(
                                widget.meetingEntity.lastModifiedByName,
                                style: TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black54,
                                ),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 6),
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Modified At: ",
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black87,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              TextSpan(
                                text: widget.meetingEntity.lastModifiedDate,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.black54,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DetailItemWidgets extends StatelessWidget {
  const DetailItemWidgets({
    super.key,

    required this.name,
    required this.color,
    required this.value,
  });
  final String name;
  final Color color;

  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              name,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Colors.white,
              ),
            ),
          ),
          SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
                color: Colors.black87,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DetailInfoWidget extends StatelessWidget {
  const DetailInfoWidget({
    super.key,
    required this.title,
    this.widget,
    required this.subtitle,
  });

  final String title;
  final String subtitle;
  final Widget? widget;
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            title,
            textAlign: TextAlign.end,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        Expanded(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              widget != null
                  ? Row(children: [widget!, SizedBox(width: 8)])
                  : const SizedBox(width: 0),
              Expanded(
                child: Text(
                  subtitle,
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

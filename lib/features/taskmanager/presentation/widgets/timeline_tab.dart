import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';
import '../../data/models/timeline_model.dart';

class TimelinePage extends StatefulWidget {
  final int projectId;

  const TimelinePage({super.key, required this.projectId});

  @override
  State<TimelinePage> createState() => _TimelinePageState();
}

class _TimelinePageState extends State<TimelinePage> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<TaskmanagerBloc>().add(FetchTimelineEvent(widget.projectId));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<TaskmanagerBloc, TaskManagerState>(
        builder: (context, state) {
          if (state is TimelineLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is TimelineError) {
            return Center(child: Text(state.message));
          }

          if (state is TimelineLoaded) {
            final data = state.data;

            return RefreshIndicator(
              onRefresh: () async {
                context.read<TaskmanagerBloc>().add(
                  FetchTimelineEvent(widget.projectId),
                );
              },
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  _buildHeader(data),
                  const SizedBox(height: 16),

                  ...data.timelineItems.map((item) => _buildTimelineItem(item)),
                ],
              ),
            );
          }

          return const SizedBox();
        },
      ),
    );
  }

  // ================= HEADER =================
  Widget _buildHeader(TimelineDataModel data) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Colors.blue.shade600, Colors.blue.shade400],
        ),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            data.projectTitle,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            "Duration: ${data.projectDuration} days",
            style: const TextStyle(color: Colors.white70),
          ),
          Text(
            "Start: ${data.projectStartDate.toLocal().toString().split(' ')[0]}",
            style: const TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // ================= TIMELINE ITEM =================
  Widget _buildTimelineItem(TimelineItemModel item) {
    final isRoot = item.level == 0;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Timeline line
        Column(
          children: [
            Container(
              margin: const EdgeInsets.only(top: 8),
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: isRoot ? Colors.blue : Colors.green,
                shape: BoxShape.circle,
              ),
            ),
            Container(width: 2, height: 80, color: Colors.grey.shade300),
          ],
        ),

        const SizedBox(width: 12),

        // Card content
        Expanded(
          child: Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Title
                Text(
                  item.title,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: isRoot ? FontWeight.bold : FontWeight.w600,
                  ),
                ),

                const SizedBox(height: 8),

                // Chips row
                Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _chip("Head: ${item.headName ?? "N/A"}"),
                    _chip(
                      "Employees: ${item.involvedEmployeesNames ?? "None"}",
                    ),
                    if (item.workStage != null)
                      _chip("Stage: ${item.workStage}"),
                  ],
                ),

                const SizedBox(height: 10),

                // Remarks
                if (item.remarks.isNotEmpty)
                  Text(
                    _parseQuill(item.remarks),
                    style: TextStyle(color: Colors.grey.shade700, height: 1.3),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ================= CHIP =================
  Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(text, style: const TextStyle(fontSize: 12)),
    );
  }

  // ================= QUILL PARSER =================
  String _parseQuill(String input) {
    try {
      final decoded = jsonDecode(input);
      final doc = Document.fromJson(decoded);
      return doc.toPlainText().trim();
    } catch (e) {
      return input;
    }
  }
}

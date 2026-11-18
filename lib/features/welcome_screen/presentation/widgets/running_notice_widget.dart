import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/bloc/clean_kathmandu_bloc.dart';
import '../bloc/events/clean_kathmandu_event.dart';
import '../bloc/states/clean_kathmandu_state.dart';

class RunningNoticeWidget extends StatelessWidget {
  const RunningNoticeWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CleanKathmanduBloc, CleanKathmanduState>(
      builder: (context, state) {
        if (state.runningNoticeStatus == RequestStatus.loading ||
            state.runningNoticeStatus == RequestStatus.initial) {
          return const SizedBox();
        }

        if (state.runningNoticeStatus == RequestStatus.failure) {
          return const SizedBox();
        }

        final notice = state.runningNotice;

        if (notice == null) {
          return const SizedBox();
        }

        return Container(
          width: double.infinity,
          margin: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 8,
          ),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.orange.shade50,
            border: Border.all(
              color: Colors.orange.shade200,
            ),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.campaign,
                    color: Colors.deepOrange,
                  ),
                  const SizedBox(width: 8),
                  const Expanded(
                    child: Text(
                      'Running Notice',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      context.read<CleanKathmanduBloc>().add(
                            LoadRunningNoticeEvent(),
                          );
                    },
                    icon: const Icon(Icons.refresh),
                  ),
                ],
              ),
              Text(
                notice.title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Text(notice.description),
            ],
          ),
        );
      },
    );
  }
}

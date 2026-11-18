import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:auto_route/auto_route.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/features/welcome_screen/domain/entities/activity_entity.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/bloc/bloc/activity_bloc.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/bloc/events/activity_event.dart';
import 'package:mero_din_app/features/welcome_screen/presentation/bloc/states/activity_state.dart';
import 'package:mero_din_app/injection_container.dart';

@RoutePage()
class ActivityPage extends StatelessWidget {
  const ActivityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<ActivityBloc>()..add(LoadActivitiesEvent()),
      child: const ActivityView(),
    );
  }
}

class ActivityView extends StatelessWidget {
  const ActivityView({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 100,
          width: double.infinity,
          padding: const EdgeInsets.only(top: 30),
          alignment: Alignment.center,
          decoration: const BoxDecoration(
            color: Color(0xFF2E7D32),
          ),
          child: const Text(
            'Activities',
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
            ),
          ),
        ),
        Expanded(
          child: BlocBuilder<ActivityBloc, ActivityState>(
            builder: (context, state) {
              switch (state.status) {
                case ActivityStatus.initial:
                case ActivityStatus.loading:
                  return const Center(
                    child: CircularProgressIndicator(),
                  );

                case ActivityStatus.failure:
                  return Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.errorMessage,
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: () {
                            context.read<ActivityBloc>().add(
                                  LoadActivitiesEvent(),
                                );
                          },
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  );

                case ActivityStatus.success:
                  if (state.activities.isEmpty) {
                    return const Center(
                      child: Text('No activities found'),
                    );
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      context.read<ActivityBloc>().add(
                            RefreshActivitiesEvent(),
                          );

                      await context
                          .read<ActivityBloc>()
                          .stream
                          .firstWhere(
                            (state) =>
                                state.status == ActivityStatus.success ||
                                state.status == ActivityStatus.failure,
                          );
                    },
                    child: ListView.builder(
                      padding: const EdgeInsets.only(top: 10),
                      itemCount: state.activities.length,
                      itemBuilder: (context, index) {
                        final activity = state.activities[index];

                        return _buildActivityCard(
                          context,
                          activity,
                        );
                      },
                    ),
                  );
              }
            },
          ),
        ),
      ],
    );
  }

  Widget _buildActivityCard(
    BuildContext context,
    ActivityEntity activity,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: () {
        context.router.push(
          ActivityDetailRoute(activity: activity),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 5,
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (activity.thumbnailPicUrl.isNotEmpty)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.network(
                  activity.thumbnailPicUrl,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, __, ___) {
                    return _imagePlaceholder();
                  },
                ),
              )
            else
              _imagePlaceholder(),
            const SizedBox(height: 12),
            Text(
              activity.title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Tap to view details',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: Colors.green,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      height: 180,
      width: double.infinity,
      color: Colors.grey[200],
      child: const Icon(
        Icons.broken_image,
        size: 40,
      ),
    );
  }
}
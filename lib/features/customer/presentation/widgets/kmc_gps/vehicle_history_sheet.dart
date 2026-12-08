import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/vehicle_history/vehicle_history_bloc.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/vehicle_history/vehicle_history_event.dart';
import 'package:mero_din_app/features/customer/presentation/bloc/vehicle_history/vehicle_history_state.dart';
import 'vehicle_history_list.dart';

class VehicleHistorySheet extends StatelessWidget {
  const VehicleHistorySheet({super.key});

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.30,
      minChildSize: 0.30,
      maxChildSize: 0.75,
      builder: (context, scrollController) {
        return Container(
          color: Colors.white,
          child: BlocBuilder<VehicleHistoryBloc, VehicleHistoryState>(
            builder: (context, state) {
              if (state is VehicleHistoryLoading ||
                  state is VehicleHistoryInitial) {
                return const Center(child: CircularProgressIndicator());
              }

              if (state is VehicleHistoryError) {
                return Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(state.message),
                      const SizedBox(height: 10),
                      ElevatedButton(
                        onPressed: () {
                          context.read<VehicleHistoryBloc>().add(
                            FetchVehicleHistoryEvent(),
                          );
                        },
                        child: const Text('Retry'),
                      ),
                    ],
                  ),
                );
              }

              if (state is VehicleHistoryLoaded) {
                final history = state.history;

                return DefaultTabController(
                  length: 3,
                  child: Column(
                    children: [
                      const SizedBox(height: 8),
                      Container(
                        height: 6,
                        width: 50,
                        decoration: BoxDecoration(
                          color: Colors.black,
                          borderRadius: BorderRadius.circular(6),
                        ),
                      ),
                      const SizedBox(height: 12),

                      const TabBar(
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelColor: Colors.white,
                        unselectedLabelColor: Colors.black,
                        indicator: BoxDecoration(
                          color: Color(0xFF2E7D32),
                          borderRadius: BorderRadius.all(Radius.circular(5)),
                        ),
                        tabs: [
                          Tab(text: 'Past'),
                          Tab(text: 'Present'),
                          Tab(text: 'Future'),
                        ],
                      ),

                      Expanded(
                        child: TabBarView(
                          children: [
                            VehicleHistoryList(
                              key: const PageStorageKey('oldHistory'),
                              data: history.oldHistory,
                            ),
                            VehicleHistoryList(
                              key: const PageStorageKey('todayHistory'),
                              data: history.todays,
                            ),
                            VehicleHistoryList(
                              key: const PageStorageKey('futureHistory'),
                              data: history.future,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }

              return const SizedBox.shrink();
            },
          ),
        );
      },
    );
  }
}

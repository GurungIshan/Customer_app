import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/call_log_cubit.dart';

@RoutePage()
class PhoneCallLogPage extends StatelessWidget {
  const PhoneCallLogPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recent Calls')),
      body: Padding(
        padding: const EdgeInsets.only(top: 10),
        child: BlocBuilder<CallLogCubit, CallLogState>(
          builder: (context, state) {
            if (state.isLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state.error != null) {
              return Center(child: Text('Error: ${state.error}'));
            } else if (state.calls.isEmpty) {
              return const Center(child: Text('No call logs found'));
            }

            return ListView.builder(
              itemCount: state.calls.length,
              itemBuilder: (context, index) {
                final call = state.calls[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Card(
                    child: ListTile(
                      onTap: () {
                        context.router.pop(call);
                      },
                      title: Text(call.name ?? call.number),
                      subtitle: Text(
                        'Duration: ${call.duration}s\nDate: ${call.timestamp}',
                      ),
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.read<CallLogCubit>().fetchCallLogs(),
        child: const Icon(Icons.refresh),
      ),
    );
  }
}

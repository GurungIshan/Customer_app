import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_bloc.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_event.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_state.dart';

class StandardDateScreen extends StatefulWidget {
  const StandardDateScreen({super.key});

  @override
  State<StandardDateScreen> createState() => _StandardDateScreenState();
}

class _StandardDateScreenState extends State<StandardDateScreen> {
  @override
  void initState() {
    super.initState();
    context.read<StandardDateBloc>().add(FetchStandardDates());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<StandardDateBloc, StandardDateState>(
        builder: (context, state) {
          if (state is StandardDateLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is StandardDateLoaded) {
            return ListView.builder(
              itemCount: state.dates.length,
              itemBuilder: (context, index) {
                final date = state.dates[index];
                return ListTile(
                  title: Text(date.title),
                  subtitle: Text(date.date),
                );
              },
            );
          } else if (state is StandardDateError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }
}

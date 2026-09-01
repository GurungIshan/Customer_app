// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:http/http.dart';
// import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_bloc.dart';
// import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_event.dart';
// import 'package:mero_din_app/features/taskmanager/presentation/bloc/taskmanager_state.dart';

// class TaskSearchSheet extends StatefulWidget {
//   const TaskSearchSheet({super.key});

//   @override
//   State<TaskSearchSheet> createState() => _TaskSearchSheetState();
// }

// class _TaskSearchSheetState extends State<TaskSearchSheet> {
//   final TextEditingController searchController = TextEditingController();
//   int? selectedPriority;
//   int? selectedEmployeeId;

//   @override
//   void initState() {
//     super.initState();
//     // Load priorities and employees from BLoC
//     context.read<TaskmanagerBloc>().add(LoadFilterDataEvent());
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Padding(
//       padding: EdgeInsets.only(
//         left: 16,
//         right: 16,
//         top: 16,
//         bottom: MediaQuery.of(context).viewInsets.bottom + 16,
//       ),
//       child: BlocBuilder<TaskmanagerBloc, TaskManagerState>(
//         builder: (context, state) {
//           if (state is EmployeeLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }

//           if (state is EmployeeError) {
//             return Center(child: Text("Error: ${state.message}"));
//           }

//           if (state is TaskFilterDataLoaded) {
//             return Column(
//               mainAxisSize: MainAxisSize.min,
//               children: [

//                 TextField(
//                   controller: searchController,
//                   decoration: const InputDecoration(
//                     labelText: "Search Task",
//                     prefixIcon: Icon(Icons.search),
//                     border: OutlineInputBorder(),
//                   ),
//                 ),

//                 const SizedBox(height: 16),


//                 DropdownButtonFormField<int>(
//                   value: selectedPriority,
//                   decoration: const InputDecoration(
//                     labelText: "Priority",
//                     border: OutlineInputBorder(),
//                   ),
//                   items: state.priorities.map((p) {
//                     return DropdownMenuItem(
//                       value: p.key,
//                       child: Text(p.value),
//                     );
//                   }).toList(),
//                   onChanged: (value) {
//                     setState(() => selectedPriority = value);
//                   },
//                 ),

//                 const SizedBox(height: 16),


//                 DropdownButtonFormField<int>(
//                   value: selectedEmployeeId,
//                   decoration: const InputDecoration(
//                     labelText: "Project Head",
//                     border: OutlineInputBorder(),
//                   ),
//                   items: state.employees.map((e) {
//                     return DropdownMenuItem(
//                       value: e.id,
//                       child: Text(e.fullName),
//                     );
//                   }).toList(),
//                   onChanged: (value) {
//                     setState(() => selectedEmployeeId = value);
//                   },
//                 ),

//                 const SizedBox(height: 20),

//                 ElevatedButton(
//                   onPressed: () {
//                     Navigator.pop(context, {
//                       "query": searchController.text,
//                       "priority": selectedPriority,
//                       "employeeId": selectedEmployeeId,
//                     });
//                   },
//                   child: const Text("Apply Filters"),
//                 ),
//               ],
//             );
//           }

//           return const SizedBox();
//         },
//       ),
//     );
//   }
// }
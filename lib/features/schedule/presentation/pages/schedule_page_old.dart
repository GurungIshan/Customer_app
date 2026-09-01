// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
// import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';
// import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_bloc.dart';
// import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_event.dart';
// import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_state.dart';
// import 'package:mero_din_app/features/holidays/presentation/pages/standard_date_details.dart';
// import 'package:mero_din_app/features/schedule/domain/entities/get_schedule_entity.dart';
// import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_bloc.dart';
// import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_event.dart';
// import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_state.dart';
// import 'package:mero_din_app/features/schedule/presentation/pages/add_schedule_form.dart';
// import 'package:mero_din_app/features/schedule/presentation/widgets/copy_schedule.dart';
// import 'package:mero_din_app/common/widgets/drawer.dart';
// import 'package:nepali_utils/nepali_utils.dart';

// class SchedulePage extends StatefulWidget {
//   const SchedulePage({super.key, required this.currentTeamInfo});
//   final CurrentTeamInfoEntity currentTeamInfo;

//   @override
//   State<SchedulePage> createState() => _SchedulePageState();
// }

// class _SchedulePageState extends State<SchedulePage> {
//   late NepaliDateTime _focusedDay;
//   NepaliDateTime? _selectedDay;

//   @override
//   void initState() {
//     super.initState();

//     _focusedDay = NepaliDateTime.now();
//     _selectedDay = NepaliDateTime(
//       _focusedDay.year,
//       _focusedDay.month,
//       _focusedDay.day,
//     );
//     final fromNepali = NepaliDateTime(_focusedDay.year, _focusedDay.month, 1);
//     final toNepali = NepaliDateTime(
//       _focusedDay.year,
//       _focusedDay.month,
//       _daysInMonth(_focusedDay),
//     );
//     final fromDateString = NepaliDateFormat('yyyy-MM-dd').format(fromNepali);
//     final toDateString = NepaliDateFormat('yyyy-MM-dd').format(toNepali);
//     context.read<ScheduleBloc>().add(
//       LoadSchedules(fromDateString, toDateString),
//     );

//     context.read<StandardDateBloc>().add(LoadLocalStandardDatesEvent());
//   }

//   void _fetchSchedulesForFocusedMonth() {
//     final fromNepali = NepaliDateTime(_focusedDay.year, _focusedDay.month, 1);
//     final toNepali = NepaliDateTime(
//       _focusedDay.year,
//       _focusedDay.month,
//       _daysInMonth(_focusedDay),
//     );
//     final fromDateString = NepaliDateFormat('yyyy-MM-dd').format(fromNepali);
//     final toDateString = NepaliDateFormat('yyyy-MM-dd').format(toNepali);

//     context.read<ScheduleBloc>().add(
//       LoadSchedules(fromDateString, toDateString),
//     );
//   }

//   /// Custom Nepali Month Header
//   Widget _buildNepaliHeader() {
//     final monthName = NepaliDateFormat.MMMM(
//       Language.nepali,
//     ).format(_focusedDay);
//     final year = NepaliNumberFormat(
//       language: Language.nepali,
//     ).format(_focusedDay.year);

//     return Row(
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         IconButton(
//           icon: const Icon(Icons.chevron_left),
//           onPressed: () {
//             setState(() {
//               int year = _focusedDay.year;
//               int month = _focusedDay.month - 1;
//               if (month < 1) {
//                 month = 12;
//                 year -= 1;
//               }
//               _focusedDay = NepaliDateTime(year, month, 1);
//               _fetchSchedulesForFocusedMonth();
//             });
//           },
//         ),
//         Text(
//           '$monthName $year',
//           style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         ),
//         IconButton(
//           icon: const Icon(Icons.chevron_right),
//           onPressed: () {
//             setState(() {
//               int year = _focusedDay.year;
//               int month = _focusedDay.month + 1;
//               if (month > 12) {
//                 month = 1;
//                 year += 1;
//               }
//               _focusedDay = NepaliDateTime(year, month, 1);
//               _fetchSchedulesForFocusedMonth();
//             });
//           },
//         ),
//       ],
//     );
//   }

//   int _daysInMonth(NepaliDateTime date) {
//     final nextMonth = NepaliDateTime(date.year, date.month + 1, 1);
//     return nextMonth.subtract(const Duration(days: 1)).day;
//   }

//   int _firstWeekOffset(NepaliDateTime date) {
//     final firstDay = NepaliDateTime(date.year, date.month, 1).toDateTime();
//     final weekday = firstDay.weekday;
//     return weekday % 7;
//   }

//   @override
//   Widget build(BuildContext context) {
//     return RefreshIndicator(
//       onRefresh: () async {
//         final fromNepali = NepaliDateTime(
//           _focusedDay.year,
//           _focusedDay.month,
//           1,
//         );
//         final toNepali = NepaliDateTime(
//           _focusedDay.year,
//           _focusedDay.month,
//           _daysInMonth(_focusedDay),
//         );

//         final fromDateString = NepaliDateFormat(
//           'yyyy-MM-dd',
//         ).format(fromNepali);
//         final toDateString = NepaliDateFormat('yyyy-MM-dd').format(toNepali);
//         context.read<ScheduleBloc>().add(
//           LoadSchedules(fromDateString, toDateString),
//         );

//         await Future.delayed(const Duration(seconds: 1));
//       },
//       // return _buildNepaliCalendarWithList(
//       //   scheduleState.schedules,
//       //   holidayState.dates,
//       // );

//       //मेरो तालिका
//       child: Scaffold(
//         appBar: AppBar(title: const Text('My Schedule')),
//         drawer: AppDrawer(currentTeamInfo: widget.currentTeamInfo),
//         body: BlocBuilder<StandardDateBloc, StandardDateState>(
//           builder: (context, holidayState) {
//             return BlocBuilder<ScheduleBloc, ScheduleState>(
//               builder: (context, scheduleState) {
//                 if (scheduleState is ScheduleLoading &&
//                     holidayState is StandardDateLoading) {
//                   return const Center(child: CircularProgressIndicator());
//                 }

//                 final schedules = (scheduleState is GetScheduleLoaded)
//                     ? scheduleState.schedules
//                     : <ScheduleGroupEntity>[];

//                 final holidays = holidayState is StandardDateLoaded
//                     ? holidayState.dates
//                     : <StandardDateEntity>[];

//                 if (scheduleState is ScheduleError &&
//                     holidayState is StandardDateError) {
//                   return Center(
//                     child: Text(
//                       "Failed to load both schedules and holidays.\n"
//                       "${scheduleState.message}\n${holidayState.message}",
//                       textAlign: TextAlign.center,
//                     ),
//                   );
//                 }

//                 if (holidayState is StandardDateError) {
//                   WidgetsBinding.instance.addPostFrameCallback((_) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text(" Failed to load holidays")),
//                     );
//                   });
//                 }

//                 if (scheduleState is ScheduleError) {
//                   WidgetsBinding.instance.addPostFrameCallback((_) {
//                     ScaffoldMessenger.of(context).showSnackBar(
//                       SnackBar(content: Text("⚠️ Failed to load schedules")),
//                     );
//                   });
//                 }

//                 return _buildNepaliCalendarWithList(schedules, holidays);
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }

//   Widget _buildNepaliCalendarWithList(
//     List<ScheduleGroupEntity> schedules,
//     List<StandardDateEntity> holidays,
//   ) {
//     final daysInMonth = _daysInMonth(_focusedDay);
//     final firstWeekOffset = _firstWeekOffset(_focusedDay);
//     NepaliDateTime previousMonth(NepaliDateTime date) {
//       int year = date.year;
//       int month = date.month - 1;
//       if (month < 1) {
//         month = 12;
//         year -= 1;
//       }
//       return NepaliDateTime(year, month, 1);
//     }

//     NepaliDateTime nextMonths(NepaliDateTime date) {
//       int year = date.year;
//       int month = date.month + 1;
//       if (month > 12) {
//         month = 1;
//         year += 1;
//       }
//       return NepaliDateTime(year, month, 1);
//     }

//     final prevMonth = previousMonth(_focusedDay);
//     final nextMonth = nextMonths(_focusedDay);

//     final daysInPrevMonth = _daysInMonth(prevMonth);
//     // Next month info

//     final totalCells = ((firstWeekOffset + daysInMonth) / 7).ceil() * 7;
//     final selectedSchedules = <GetScheduleEntity>[];
//     if (_selectedDay != null) {
//       final group = schedules.cast<ScheduleGroupEntity?>().firstWhere((g) {
//         try {
//           final parts = g!.date.split('/');
//           if (parts.length < 3) return false;
//           final y = int.parse(parts[0]);
//           final m = int.parse(parts[1]);
//           final d = int.parse(parts[2]);
//           // final bs = NepaliDateTime(y, m, d);
//           final engDate = DateTime(y, m, d);
//           final bsDate = engDate.toNepaliDateTime();
//           return bsDate.year == _selectedDay!.year &&
//               bsDate.month == _selectedDay!.month &&
//               bsDate.day == _selectedDay!.day;
//         } catch (_) {
//           return false;
//         }
//       }, orElse: () => null);

//       if (group != null) {
//         selectedSchedules.addAll(group.schedules);
//       }
//     }

//     // final selectedSchedules = _selectedDay == null
//     //     ? []
//     //     : schedules.firstWhere(
//     //         (g) {
//     //           try {
//     //             final parts = g.date.split('T').first.split('-');
//     //             if (parts.length < 3) return false;
//     //             final y = int.parse(parts[0]);
//     //             final m = int.parse(parts[1]);
//     //             final d = int.parse(parts[2]);
//     //             final bs = NepaliDateTime(y, m, d);
//     //             return bs.year == _selectedDay!.year &&
//     //                 bs.month == _selectedDay!.month &&
//     //                 bs.day == _selectedDay!.day;
//     //           } catch (_) {
//     //             return false;
//     //           }
//     //         },
//     //         orElse: () =>
//     //             ScheduleGroupEntity(date: '', callCount: 0, schedules: []),
//     //       ).schedules;

//     return GestureDetector(
//       onHorizontalDragEnd: (details) {
//         if (details.primaryVelocity != null) {
//           if (details.primaryVelocity! < 0) {
//             setState(() {
//               int year = _focusedDay.year;
//               int month = _focusedDay.month + 1;
//               if (month > 12) {
//                 month = 1;
//                 year++;
//               }
//               _focusedDay = NepaliDateTime(year, month, 1);
//               _fetchSchedulesForFocusedMonth();
//             });
//           } else if (details.primaryVelocity! > 0) {
//             setState(() {
//               int year = _focusedDay.year;
//               int month = _focusedDay.month - 1;
//               if (month < 1) {
//                 month = 12;
//                 year--;
//               }
//               _focusedDay = NepaliDateTime(year, month, 1);
//               _fetchSchedulesForFocusedMonth();
//             });
//           }
//         }
//       },
//       child: SingleChildScrollView(
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.start,
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             const SizedBox(height: 6),
//             _buildNepaliHeader(),
//             const SizedBox(height: 6),

//             // Weekdays Header
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: const [
//                 Text('आइत', style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text('सोम', style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text('मङ्गल', style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text('बुध', style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text('बिही', style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text('शुक्र', style: TextStyle(fontWeight: FontWeight.bold)),
//                 Text(
//                   'शनि',
//                   style: TextStyle(
//                     fontWeight: FontWeight.bold,
//                     color: Colors.red,
//                   ),
//                 ),
//               ],
//             ),
//             const SizedBox(height: 4),

//             GridView.builder(
//               shrinkWrap: true,
//               physics: const NeverScrollableScrollPhysics(),
//               gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//                 crossAxisCount: 7,
//                 childAspectRatio: 1.2,
//               ),
//               itemCount: totalCells,
//               itemBuilder: (context, index) {
//                 NepaliDateTime currentDate;
//                 bool isOutsideMonth = false;

//                 if (index < firstWeekOffset) {
//                   // Previous month
//                   final day = daysInPrevMonth - firstWeekOffset + index + 1;
//                   currentDate = NepaliDateTime(
//                     prevMonth.year,
//                     prevMonth.month,
//                     day,
//                   );
//                   isOutsideMonth = true;
//                 } else if (index < firstWeekOffset + daysInMonth) {
//                   // Current month
//                   final day = index - firstWeekOffset + 1;
//                   currentDate = NepaliDateTime(
//                     _focusedDay.year,
//                     _focusedDay.month,
//                     day,
//                   );
//                 } else {
//                   final day = index - (firstWeekOffset + daysInMonth) + 1;
//                   currentDate = NepaliDateTime(
//                     nextMonth.year,
//                     nextMonth.month,
//                     day,
//                   );
//                   isOutsideMonth = true;
//                 }

//                 final isSelected =
//                     _selectedDay != null &&
//                     _selectedDay!.year == currentDate.year &&
//                     _selectedDay!.month == currentDate.month &&
//                     _selectedDay!.day == currentDate.day;

//                 final weekday = currentDate.toDateTime().weekday;
//                 final isSaturday = weekday == DateTime.saturday;

//                 final hasData = schedules.any((group) {
//                   try {
//                     final parts = group.date.split('/');
//                     if (parts.length < 3) return false;

//                     final y = int.parse(parts[0]);
//                     final m = int.parse(parts[1]);
//                     final d = int.parse(parts[2]);

//                     final engDate = DateTime(y, m, d);
//                     final bsDate = engDate.toNepaliDateTime();

//                     return bsDate.year == currentDate.year &&
//                         bsDate.month == currentDate.month &&
//                         bsDate.day == currentDate.day &&
//                         group.schedules.isNotEmpty;
//                   } catch (_) {
//                     return false;
//                   }
//                 });

//                 final isHoliday = holidays.any((h) {
//                   try {
//                     final parts = h.date.split('/');
//                     if (parts.length < 3) return false;
//                     final y = int.parse(parts[0]);
//                     final m = int.parse(parts[1]);
//                     final d = int.parse(parts[2]);
//                     final bsDate = NepaliDateTime(y, m, d);
//                     return bsDate.year == currentDate.year &&
//                         bsDate.month == currentDate.month &&
//                         bsDate.day == currentDate.day;
//                   } catch (_) {
//                     return false;
//                   }
//                 });

//                 return GestureDetector(
//                   onTap: () {
//                     setState(() {
//                       _selectedDay = currentDate;
//                     });
//                   },
//                   child: Container(
//                     decoration: BoxDecoration(
//                       color: isSelected
//                           ? Colors.blueAccent.withOpacity(0.2)
//                           : Colors.transparent,
//                       border: Border.all(
//                         color: isSelected ? Colors.blue : Colors.grey.shade300,
//                       ),
//                     ),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Text(
//                           NepaliNumberFormat().format(currentDate.day),
//                           style: TextStyle(
//                             fontSize: 16,
//                             fontWeight: FontWeight.bold,
//                             color: isOutsideMonth
//                                 ? Colors.grey
//                                 : isSaturday
//                                 ? Colors.red
//                                 : isHoliday
//                                 ? Colors.red
//                                 : hasData
//                                 ? Colors.green
//                                 : Colors.black,
//                           ),
//                         ),
//                         const SizedBox(height: 2),
//                         Align(
//                           alignment: Alignment.bottomRight,
//                           child: Padding(
//                             padding: const EdgeInsets.symmetric(horizontal: 4),
//                             child: Text(
//                               '${currentDate.toDateTime().day}',
//                               style: TextStyle(
//                                 fontSize: 12,
//                                 color: isOutsideMonth
//                                     ? Colors.grey
//                                     : isHoliday
//                                     ? Colors.redAccent
//                                     : Colors.grey[700],
//                               ),
//                             ),
//                           ),
//                         ),
//                         Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                           children: [
//                             if (hasData && !isOutsideMonth)
//                               const Padding(
//                                 padding: EdgeInsets.only(top: 2),
//                                 child: CircleAvatar(
//                                   radius: 3,
//                                   backgroundColor: Colors.green,
//                                 ),
//                               ),
//                             if (isHoliday && !isOutsideMonth)
//                               const Padding(
//                                 padding: EdgeInsets.only(top: 2),
//                                 child: CircleAvatar(
//                                   radius: 3,
//                                   backgroundColor: Colors.red,
//                                 ),
//                               ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 );
//               },
//             ),

//             const SizedBox(height: 16),

//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 ElevatedButton(
//                   onPressed: () {
//                     if (_selectedDay != null) {
//                       showModalBottomSheet(
//                         context: context,
//                         isScrollControlled: true,
//                         builder: (_) => Material(
//                           borderRadius: const BorderRadius.vertical(
//                             top: Radius.circular(16),
//                           ),
//                           child: BottomScheduleForm(
//                             selectedDate: _selectedDay!,
//                           ),
//                         ),
//                       );
//                     } else {
//                       ScaffoldMessenger.of(context).showSnackBar(
//                         const SnackBar(content: Text('कृपया मिति छान्नुहोस्')),
//                       );
//                     }
//                   },
//                   child: const Text("नयाँ तालिका थप्नुहोस्"),
//                 ),
//                 const SizedBox(width: 10),
//               ],
//             ),

//             const SizedBox(height: 16),

//             // Selected Day Schedule List
//             if (_selectedDay != null) ...[
//               // Nepali + English date header
//               Padding(
//                 padding: const EdgeInsets.symmetric(
//                   horizontal: 16,
//                   vertical: 8,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       NepaliNumberFormat(
//                         language: Language.nepali,
//                       ).format(_selectedDay!.day),
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                       ),
//                     ),
//                     const SizedBox(height: 2),

//                     Text(
//                       "${NepaliDateFormat.MMMM(Language.nepali).format(_selectedDay!)} ${NepaliNumberFormat(language: Language.nepali).format(_selectedDay!.year)}",
//                       style: const TextStyle(color: Colors.grey, fontSize: 14),
//                     ),
//                     const SizedBox(height: 4),
//                     Text(
//                       NepaliDateFormat.E(Language.nepali).format(_selectedDay!),
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     const SizedBox(height: 4),
//                   ],
//                 ),
//               ),

//               // Holidays
//               ...holidays
//                   .where((h) {
//                     final parts = h.date.split('/');
//                     if (parts.length < 3) return false;
//                     final y = int.parse(parts[0]);
//                     final m = int.parse(parts[1]);
//                     final d = int.parse(parts[2]);
//                     final bs = NepaliDateTime(y, m, d);
//                     return bs.year == _selectedDay!.year &&
//                         bs.month == _selectedDay!.month &&
//                         bs.day == _selectedDay!.day;
//                   })
//                   .map(
//                     (h) => GestureDetector(
//                       onTap: () {
//                         Navigator.push(
//                           context,
//                           MaterialPageRoute(
//                             builder: (context) =>
//                                 StandardDateDetails(standardDateEntity: h),
//                           ),
//                         );
//                       },
//                       child: Container(
//                         margin: const EdgeInsets.symmetric(
//                           horizontal: 16,
//                           vertical: 6,
//                         ),
//                         padding: EdgeInsets.all(12),
//                         width: double.infinity,
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(12),
//                           border: Border.all(width: 2, color: Colors.red),
//                         ),
//                         child: Column(
//                           children: [
//                             Text(
//                               h.date,
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 14,
//                                 color: Colors.black87,
//                               ),
//                             ),
//                             Text(
//                               h.title,
//                               style: const TextStyle(
//                                 fontWeight: FontWeight.bold,
//                                 fontSize: 16,
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),

//               // Schedules
//               ...selectedSchedules.map(
//                 (s) => Card(
//                   elevation: 2,
//                   margin: const EdgeInsets.symmetric(
//                     horizontal: 16,
//                     vertical: 6,
//                   ),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   child: ListTile(
//                     contentPadding: const EdgeInsets.symmetric(
//                       horizontal: 16,
//                       vertical: 8,
//                     ),
//                     leading: const CircleAvatar(
//                       radius: 20,
//                       backgroundColor: Colors.green,
//                       child: Icon(Icons.event, color: Colors.white, size: 20),
//                     ),
//                     title: Text(
//                       s.title,
//                       style: const TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     subtitle: Text(
//                       "Time: ${s.scheduleTime}",
//                       style: const TextStyle(
//                         fontSize: 14,
//                         color: Colors.black87,
//                       ),
//                     ),
//                     trailing: CustomePopMenu(data: s),
//                   ),
//                 ),
//               ),
//             ],

//             const SizedBox(height: 32),
//           ],
//         ),
//       ),
//     );
//   }
// }

// class CustomePopMenu extends StatelessWidget {
//   const CustomePopMenu({super.key, required this.data});
//   final GetScheduleEntity data;

//   @override
//   Widget build(BuildContext context) {
//     return PopupMenuButton<String>(
//       icon: Icon(Icons.more_vert),
//       onSelected: (value) async {
//         if (value == 'edit') {
//           showModalBottomSheet(
//             context: context,
//             isScrollControlled: true,
//             builder: (_) => Material(
//               borderRadius: const BorderRadius.vertical(
//                 top: Radius.circular(16),
//               ),
//               child: BottomScheduleForm(
//                 selectedDate: parseNepaliDate(data.scheduleDate),
//                 data: data,
//               ),
//             ),
//           );
//         } else if (value == 'delete') {
//           context.read<ScheduleBloc>().add(DeleteSchedule(data.id));
//         } else if (value == 'copy') {
//           final DateTime? pickedDate = await showDatePicker(
//             context: context,
//             initialDate: DateTime.now(),
//             firstDate: DateTime(2020, 1, 1),
//             lastDate: DateTime(2030, 12, 31),
//           );

//           if (pickedDate != null) {
//             final NepaliDateTime nepaliDate = NepaliDateTime.fromDateTime(
//               pickedDate,
//             );
//             copySchedule(context, data, nepaliDate);
//           }
//         }
//       },
//       itemBuilder: (BuildContext context) => [
//         PopupMenuItem(value: 'edit', child: Text('Edit')),
//         PopupMenuItem(value: 'delete', child: Text('Delete')),
//         PopupMenuItem(value: 'copy', child: Text('Copy')),
//       ],
//     );
//   }
// }

// NepaliDateTime parseNepaliDate(String date) {
//   // Expecting format: "yyyy/MM/dd"
//   final parts = date.split('/');
//   if (parts.length != 3) throw FormatException('Invalid date format');

//   final year = int.parse(parts[0]);
//   final month = int.parse(parts[1]);
//   final day = int.parse(parts[2]);

//   return NepaliDateTime(year, month, day);
// }

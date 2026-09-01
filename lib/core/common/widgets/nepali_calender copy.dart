// import 'package:flutter/material.dart';
// import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';
// import 'package:nepali_utils/nepali_utils.dart';

// typedef OnDateSelected = void Function(NepaliDateTime selectedDay);
// typedef OnMonthChanged = void Function(NepaliDateTime focusedDay);
// typedef HasEventForDay = bool Function(NepaliDateTime day);

// class NepaliCalendarWidget extends StatefulWidget {
//   final List<StandardDateEntity> holidays;
//   final OnDateSelected? onDateSelected;
//   final OnMonthChanged? onMonthChanged;
//   final HasEventForDay? hasEventForDay;

//   const NepaliCalendarWidget({
//     super.key,
//     required this.holidays,
//     this.onDateSelected,
//     this.onMonthChanged,
//     this.hasEventForDay,
//   });

//   @override
//   State<NepaliCalendarWidget> createState() => _NepaliCalendarWidgetState();
// }

// class _NepaliCalendarWidgetState extends State<NepaliCalendarWidget> {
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
//   }

//   int _daysInMonth(NepaliDateTime date) {
//     final nextMonth = NepaliDateTime(date.year, date.month + 1, 1);
//     return nextMonth.subtract(const Duration(days: 1)).day;
//   }

//   int _firstWeekOffset(NepaliDateTime date) {
//     final firstDay = NepaliDateTime(date.year, date.month, 1).toDateTime();
//     return firstDay.weekday % 7;
//   }

//   void _goToPreviousMonth() {
//     setState(() {
//       int year = _focusedDay.year;
//       int month = _focusedDay.month - 1;
//       if (month < 1) {
//         month = 12;
//         year -= 1;
//       }
//       _focusedDay = NepaliDateTime(year, month, 1);
//       if (widget.onMonthChanged != null) {
//         widget.onMonthChanged!(_focusedDay);
//       }
//     });
//   }

//   void _goToNextMonth() {
//     setState(() {
//       int year = _focusedDay.year;
//       int month = _focusedDay.month + 1;
//       if (month > 12) {
//         month = 1;
//         year += 1;
//       }
//       _focusedDay = NepaliDateTime(year, month, 1);
//       if (widget.onMonthChanged != null) {
//         widget.onMonthChanged!(_focusedDay);
//       }
//     });
//   }

//   Widget _buildHeader() {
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
//           onPressed: _goToPreviousMonth,
//         ),
//         Text(
//           '$monthName $year',
//           style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
//         ),
//         IconButton(
//           icon: const Icon(Icons.chevron_right),
//           onPressed: _goToNextMonth,
//         ),
//       ],
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     final daysInMonth = _daysInMonth(_focusedDay);
//     final firstWeekOffset = _firstWeekOffset(_focusedDay);

//     NepaliDateTime prevMonth = NepaliDateTime(
//       _focusedDay.year,
//       _focusedDay.month - 1 < 1 ? 12 : _focusedDay.month - 1,
//       1,
//     );
//     final daysInPrevMonth = _daysInMonth(prevMonth);
//     final totalCells = ((firstWeekOffset + daysInMonth) / 7).ceil() * 7;

//     return GestureDetector(
//       onHorizontalDragEnd: (details) {
//         if (details.primaryVelocity == null) return;
//         if (details.primaryVelocity!.abs() > 200) {
//           if (details.primaryVelocity! < 0) {
//             setState(() {
//               int year = _focusedDay.year;
//               int month = _focusedDay.month + 1;
//               if (month > 12) {
//                 month = 1;
//                 year++;
//               }
//               _focusedDay = NepaliDateTime(year, month, 1);
//               if (widget.onMonthChanged != null) {
//                 widget.onMonthChanged!(_focusedDay);
//               }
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
//               if (widget.onMonthChanged != null) {
//                 widget.onMonthChanged!(_focusedDay);
//               }
//             });
//           }
//         }
//       },
//       child: Column(
//         children: [
//           _buildHeader(),
//           const SizedBox(height: 6),
//           Row(
//             mainAxisAlignment: MainAxisAlignment.spaceAround,
//             children: const [
//               Text('आइत', style: TextStyle(fontWeight: FontWeight.bold)),
//               Text('सोम', style: TextStyle(fontWeight: FontWeight.bold)),
//               Text('मङ्गल', style: TextStyle(fontWeight: FontWeight.bold)),
//               Text('बुध', style: TextStyle(fontWeight: FontWeight.bold)),
//               Text('बिही', style: TextStyle(fontWeight: FontWeight.bold)),
//               Text('शुक्र', style: TextStyle(fontWeight: FontWeight.bold)),
//               Text(
//                 'शनि',
//                 style: TextStyle(
//                   fontWeight: FontWeight.bold,
//                   color: Colors.red,
//                 ),
//               ),
//             ],
//           ),
//           const SizedBox(height: 4),
//           GridView.builder(
//             shrinkWrap: true,
//             physics: const NeverScrollableScrollPhysics(),
//             gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//               crossAxisCount: 7,
//               childAspectRatio: 1.2,
//             ),
//             itemCount: totalCells,
//             itemBuilder: (context, index) {
//               NepaliDateTime currentDate;
//               bool isOutsideMonth = false;

//               if (index < firstWeekOffset) {
//                 currentDate = NepaliDateTime(
//                   prevMonth.year,
//                   prevMonth.month,
//                   daysInPrevMonth - firstWeekOffset + index + 1,
//                 );
//                 isOutsideMonth = true;
//               } else if (index < firstWeekOffset + daysInMonth) {
//                 currentDate = NepaliDateTime(
//                   _focusedDay.year,
//                   _focusedDay.month,
//                   index - firstWeekOffset + 1,
//                 );
//               } else {
//                 final nextMonth = NepaliDateTime(
//                   _focusedDay.year,
//                   _focusedDay.month + 1 > 12 ? 1 : _focusedDay.month + 1,
//                   1,
//                 );
//                 currentDate = NepaliDateTime(
//                   nextMonth.year,
//                   nextMonth.month,
//                   index - (firstWeekOffset + daysInMonth) + 1,
//                 );
//                 isOutsideMonth = true;
//               }

//               final isSelected =
//                   _selectedDay != null &&
//                   _selectedDay!.year == currentDate.year &&
//                   _selectedDay!.month == currentDate.month &&
//                   _selectedDay!.day == currentDate.day;

//               // final hasData = widget.schedules.any((group) {
//               //   try {
//               //     final parts = group.date.split('/');
//               //     final y = int.parse(parts[0]);
//               //     final m = int.parse(parts[1]);
//               //     final d = int.parse(parts[2]);
//               //     final bsDate = DateTime(y, m, d).toNepaliDateTime();
//               //     return bsDate.year == currentDate.year &&
//               //         bsDate.month == currentDate.month &&
//               //         bsDate.day == currentDate.day &&
//               //         group.schedules.isNotEmpty;
//               //   } catch (_) {
//               //     return false;
//               //   }
//               // });
//               final hasData = widget.hasEventForDay?.call(currentDate) ?? false;

//               final isHoliday = widget.holidays.any((h) {
//                 try {
//                   final parts = h.date.split('/');
//                   final y = int.parse(parts[0]);
//                   final m = int.parse(parts[1]);
//                   final d = int.parse(parts[2]);
//                   final bsDate = NepaliDateTime(y, m, d);
//                   return bsDate.year == currentDate.year &&
//                       bsDate.month == currentDate.month &&
//                       bsDate.day == currentDate.day;
//                 } catch (_) {
//                   return false;
//                 }
//               });
//               Color? _getHolidayColor(NepaliDateTime currentDate) {
//                 for (final h in widget.holidays) {
//                   try {
//                     final parts = h.date.split('/');
//                     final y = int.parse(parts[0]);
//                     final m = int.parse(parts[1]);
//                     final d = int.parse(parts[2]);
//                     final bsDate = NepaliDateTime(y, m, d);

//                     if (bsDate.year == currentDate.year &&
//                         bsDate.month == currentDate.month &&
//                         bsDate.day == currentDate.day) {
//                       switch (h.type) {
//                         case 1:
//                           return Colors.red;
//                         // case 2:
//                         //   return Colors.blue;
//                         // case 3:
//                         //   return Colors.orange;
//                         // case 4:
//                         //   return Colors.purple;
//                         default:
//                           return Colors.black;
//                       }
//                     }
//                   } catch (_) {}
//                 }
//                 return null;
//               }

//               final Color? holidayColor = _getHolidayColor(currentDate);

//               final weekday = currentDate.toDateTime().weekday;
//               final isSaturday = weekday == DateTime.saturday;
//               return GestureDetector(
//                 onTap: () {
//                   setState(() {
//                     _selectedDay = currentDate;
//                   });
//                   if (widget.onDateSelected != null) {
//                     widget.onDateSelected!(currentDate);
//                   }
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: isSelected
//                         ? Colors.blueAccent.withOpacity(0.2)
//                         : Colors.transparent,
//                     border: Border.all(
//                       color: isSelected ? Colors.blue : Colors.grey.shade300,
//                     ),
//                   ),
//                   child: Column(
//                     mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                     children: [
//                       Text(
//                         NepaliNumberFormat().format(currentDate.day),
//                         style: TextStyle(
//                           fontSize: 16,
//                           fontWeight: FontWeight.bold,
//                           color: isOutsideMonth
//                               ? Colors.grey
//                               : isSaturday
//                               ? Colors.red
//                               : hasData
//                               ? Colors.green
//                               : holidayColor,

//                           // color: isOutsideMonth
//                           //     ? Colors.grey
//                           //     : isSaturday
//                           //     ? Colors.red
//                           //     : isHoliday
//                           //     ? Colors.red
//                           //     : hasData
//                           //     ? Colors.green
//                           //     : Colors.black,
//                         ),
//                       ),
//                       const SizedBox(height: 2),
//                       // Align(
//                       //   alignment: Alignment.bottomRight,
//                       //   child: Padding(
//                       //     padding: const EdgeInsets.symmetric(horizontal: 4),
//                       //     child:
//                       //   ),
//                       // ),
//                       Row(
//                         mainAxisAlignment: MainAxisAlignment.end,
//                         children: [
//                           if (hasData && !isOutsideMonth)
//                             const Padding(
//                               padding: EdgeInsets.only(top: 2),
//                               child: CircleAvatar(
//                                 radius: 3,
//                                 backgroundColor: Colors.green,
//                               ),
//                             ),
//                           // if (holidayColor != null
//                           //     // isHoliday
//                           //     &&
//                           //     !isOutsideMonth)
//                           //   // const Padding(
//                           //   //   padding: EdgeInsets.only(top: 2),
//                           //   //   child: CircleAvatar(
//                           //   //     radius: 3,
//                           //   //     backgroundColor: Colors.red,
//                           //   //   ),
//                           //   // ),
//                           //   Padding(
//                           //     padding: const EdgeInsets.only(top: 2),
//                           //     child: CircleAvatar(
//                           //       radius: 3,
//                           //       backgroundColor: holidayColor,
//                           //     ),
//                           //   ),
//                           SizedBox(width: 4),
//                           Text(
//                             '${currentDate.toDateTime().day}',
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: holidayColor,
//                               // color: isOutsideMonth
//                               //     ? Colors.grey
//                               //     : isHoliday
//                               //     ? Colors.redAccent
//                               //     : Colors.grey[700],
//                             ),
//                           ),
//                           SizedBox(width: 4),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//     );
//   }
// }

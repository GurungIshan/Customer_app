import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_bloc.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_event.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_state.dart';

import 'package:nepali_utils/nepali_utils.dart';

class StandardDateWithCalender extends StatefulWidget {
  const StandardDateWithCalender({super.key});

  @override
  State<StandardDateWithCalender> createState() =>
      _StandardDateWithCalenderState();
}

class _StandardDateWithCalenderState extends State<StandardDateWithCalender> {
  late NepaliDateTime _focusedDay;
  NepaliDateTime? _selectedDay;

  @override
  void initState() {
    super.initState();
    _focusedDay = NepaliDateTime.now();
    _selectedDay = NepaliDateTime(
      _focusedDay.year,
      _focusedDay.month,
      _focusedDay.day,
    );

    context.read<StandardDateBloc>().add(FetchStandardDates());
  }

  Widget _buildNepaliHeader() {
    final monthName = NepaliDateFormat.MMMM(
      Language.nepali,
    ).format(_focusedDay);
    final year = NepaliNumberFormat(
      language: Language.nepali,
    ).format(_focusedDay.year);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: () {
            setState(() {
              _focusedDay = NepaliDateTime(
                _focusedDay.year,
                _focusedDay.month - 1,
                1,
              );
            });
          },
        ),
        Text(
          '$monthName $year',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: () {
            setState(() {
              _focusedDay = NepaliDateTime(
                _focusedDay.year,
                _focusedDay.month + 1,
                1,
              );
            });
          },
        ),
      ],
    );
  }

  int _daysInMonth(NepaliDateTime date) {
    final nextMonth = NepaliDateTime(date.year, date.month + 1, 1);
    return nextMonth.subtract(const Duration(days: 1)).day;
  }

  int _firstWeekOffset(NepaliDateTime date) {
    final firstDay = NepaliDateTime(date.year, date.month, 1).toDateTime();
    return firstDay.weekday % 7;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('मानक मिति (Standard Dates)')),
      body: BlocBuilder<StandardDateBloc, StandardDateState>(
        builder: (context, state) {
          if (state is StandardDateLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is StandardDateLoaded) {
            return _buildNepaliCalendar(state.dates);
          } else if (state is StandardDateError) {
            return Center(child: Text('त्रुटि: ${state.message}'));
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildNepaliCalendar(List<StandardDateEntity> dates) {
    final daysInMonth = _daysInMonth(_focusedDay);
    final firstWeekOffset = _firstWeekOffset(_focusedDay);

    NepaliDateTime prevMonth = NepaliDateTime(
      _focusedDay.year,
      _focusedDay.month - 1,
      1,
    );
    NepaliDateTime nextMonth = NepaliDateTime(
      _focusedDay.year,
      _focusedDay.month + 1,
      1,
    );

    final daysInPrevMonth = _daysInMonth(prevMonth);
    final totalCells = ((firstWeekOffset + daysInMonth) / 7).ceil() * 7;

    // Convert standard date strings to map for quick lookup
    final holidayMap = <String, StandardDateEntity>{};
    for (var d in dates) {
      holidayMap[d.date] = d;
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 8),
          _buildNepaliHeader(),
          const SizedBox(height: 8),

          // Weekdays Header
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: const [
              Text('आइत', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('सोम', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('मङ्गल', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('बुध', style: TextStyle(fontWeight: FontWeight.bold)),
              Text('बिही', style: TextStyle(fontWeight: FontWeight.bold)),
              Text(
                'शुक्र',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
              Text(
                'शनि',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.red,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),

          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 7,
              childAspectRatio: 1.3,
            ),
            itemCount: totalCells,
            itemBuilder: (context, index) {
              NepaliDateTime currentDate;
              bool isOutsideMonth = false;

              if (index < firstWeekOffset) {
                // prev month
                final day = daysInPrevMonth - firstWeekOffset + index + 1;
                currentDate = NepaliDateTime(
                  prevMonth.year,
                  prevMonth.month,
                  day,
                );
                isOutsideMonth = true;
              } else if (index < firstWeekOffset + daysInMonth) {
                final day = index - firstWeekOffset + 1;
                currentDate = NepaliDateTime(
                  _focusedDay.year,
                  _focusedDay.month,
                  day,
                );
              } else {
                final day = index - (firstWeekOffset + daysInMonth) + 1;
                currentDate = NepaliDateTime(
                  nextMonth.year,
                  nextMonth.month,
                  day,
                );
                isOutsideMonth = true;
              }

              final nepaliDateStr =
                  '${currentDate.year}/${currentDate.month}/${currentDate.day}';
              final hasHoliday = holidayMap.containsKey(nepaliDateStr);

              final isSelected =
                  _selectedDay != null &&
                  _selectedDay!.year == currentDate.year &&
                  _selectedDay!.month == currentDate.month &&
                  _selectedDay!.day == currentDate.day;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    _selectedDay = currentDate;
                  });
                  if (hasHoliday) {
                    final holiday = holidayMap[nepaliDateStr]!;
                    showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(holiday.title),
                        content: Text(holiday.remarks),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('ठिक छ'),
                          ),
                        ],
                      ),
                    );
                  }
                },
                child: Container(
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.grey.shade300),
                    color: isSelected
                        ? Colors.blueAccent.withOpacity(0.2)
                        : Colors.transparent,
                  ),
                  child: Center(
                    child: Text(
                      NepaliNumberFormat().format(currentDate.day),
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: hasHoliday
                            ? Colors.red
                            : isOutsideMonth
                            ? Colors.grey
                            : Colors.black,
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

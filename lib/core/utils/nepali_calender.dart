import 'package:flutter/material.dart';
import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';
import 'package:nepali_utils/nepali_utils.dart';

typedef OnDateSelected = void Function(NepaliDateTime selectedDay);
typedef OnMonthChanged = void Function(NepaliDateTime focusedDay);
typedef HasEventForDay = bool Function(NepaliDateTime day);

class NepaliCalendarWidget extends StatefulWidget {
  final List<StandardDateEntity> holidays;
  final OnDateSelected? onDateSelected;
  final OnMonthChanged? onMonthChanged;
  final HasEventForDay? hasEventForDay;

  const NepaliCalendarWidget({
    super.key,
    required this.holidays,
    this.onDateSelected,
    this.onMonthChanged,
    this.hasEventForDay,
  });

  @override
  State<NepaliCalendarWidget> createState() => _NepaliCalendarWidgetState();
}

class _NepaliCalendarWidgetState extends State<NepaliCalendarWidget> {
  late PageController _pageController;
  late NepaliDateTime _focusedDay;
  NepaliDateTime? _selectedDay;

  final int _currentPageIndex = 1;

  @override
  void initState() {
    super.initState();
    _focusedDay = NepaliDateTime.now();
    _selectedDay = NepaliDateTime(
      _focusedDay.year,
      _focusedDay.month,
      _focusedDay.day,
    );
    _pageController = PageController(initialPage: _currentPageIndex);
  }

  void _onPageChanged(int page) {
    int delta = page - _currentPageIndex;
    if (delta == 0) return;

    // setState(() {
    //   _focusedDay = NepaliDateTime(
    //     _focusedDay.year + ((_focusedDay.month + delta - 1) ~/ 12),
    //     ((_focusedDay.month + delta - 1) % 12) + 1,
    //     1,
    //   );
    // });
    setState(() {
      int year = _focusedDay.year;
      int month = _focusedDay.month + delta;

      if (month > 12) {
        month = 1;
        year++;
      } else if (month < 1) {
        month = 12;
        year--;
      }

      _focusedDay = NepaliDateTime(year, month, 1);
    });

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _pageController.jumpToPage(_currentPageIndex);
    });

    widget.onMonthChanged?.call(_focusedDay);
  }

  int _daysInMonth(NepaliDateTime date) {
    final nextMonth = NepaliDateTime(date.year, date.month + 1, 1);
    return nextMonth.subtract(const Duration(days: 1)).day;
  }

  int _firstWeekOffset(NepaliDateTime date) {
    final firstDay = NepaliDateTime(date.year, date.month, 1).toDateTime();
    return firstDay.weekday % 7;
  }

  void _goToPreviousMonth() {
    _pageController.previousPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
    // setState(() {
    //   int year = _focusedDay.year;
    //   int month = _focusedDay.month - 1;
    //   if (month < 1) {
    //     month = 12;
    //     year -= 1;
    //   }
    //   _focusedDay = NepaliDateTime(year, month, 1);
    //   widget.onMonthChanged?.call(_focusedDay);
    // });
  }

  void _goToNextMonth() {
    // setState(() {
    //   int year = _focusedDay.year;
    //   int month = _focusedDay.month + 1;
    //   if (month > 12) {
    //     month = 1;
    //     year += 1;
    //   }
    //   _focusedDay = NepaliDateTime(year, month, 1);
    //   widget.onMonthChanged?.call(_focusedDay);
    // });
    _pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeOut,
    );
  }

  Widget _buildHeader() {
    final monthName = NepaliDateFormat.MMMM(
      Language.nepali,
    ).format(_focusedDay);
    final year = NepaliNumberFormat(
      language: Language.nepali,
      delimiter: '',
    ).format(_focusedDay.year);
    final years = List.generate(91, (i) => 2000 + i);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButton<int>(
                value: _focusedDay.year,
                menuMaxHeight: 600,
                dropdownColor: Colors.white,
                underline: const SizedBox(),
                items: years.map((y) {
                  return DropdownMenuItem(
                    value: y,
                    child: Text(
                      NepaliNumberFormat(
                        language: Language.nepali,
                        delimiter: '',
                      ).format(y),
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (selectedYear) {
                  if (selectedYear != null) {
                    setState(() {
                      _focusedDay = NepaliDateTime(
                        selectedYear,
                        _focusedDay.month,
                        1,
                      );
                      widget.onMonthChanged?.call(_focusedDay);
                    });
                  }
                },
              ),
            ),
            SizedBox(width: 8),
            Text(
              monthName,
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ],
        ),
        Row(
          children: [
            IconButton(
              icon: const Icon(Icons.chevron_left),
              onPressed: _goToPreviousMonth,
            ),
            SizedBox(width: 10),
            IconButton(
              icon: const Icon(Icons.chevron_right),
              onPressed: _goToNextMonth,
            ),
          ],
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final daysInMonth = _daysInMonth(_focusedDay);
    final firstWeekOffset = _firstWeekOffset(_focusedDay);

    NepaliDateTime prevMonth = NepaliDateTime(
      _focusedDay.year,
      _focusedDay.month - 1 < 1 ? 12 : _focusedDay.month - 1,
      1,
    );
    final daysInPrevMonth = _daysInMonth(prevMonth);
    final totalCells = ((firstWeekOffset + daysInMonth) / 7).ceil() * 7;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        _buildHeader(),
        SizedBox(
          height: MediaQuery.of(context).size.height * 0.38,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            itemCount: 3,
            itemBuilder: (context, index) {
              NepaliDateTime monthToShow;
              if (index == 0) {
                monthToShow = NepaliDateTime(
                  _focusedDay.month == 1
                      ? _focusedDay.year - 1
                      : _focusedDay.year,
                  _focusedDay.month == 1 ? 12 : _focusedDay.month - 1,
                  1,
                );
              } else if (index == 1) {
                monthToShow = _focusedDay;
              } else {
                monthToShow = NepaliDateTime(
                  _focusedDay.month == 12
                      ? _focusedDay.year + 1
                      : _focusedDay.year,
                  _focusedDay.month == 12 ? 1 : _focusedDay.month + 1,
                  1,
                );
              }

              return SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: Column(
                    children: [
                      const SizedBox(height: 6),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: const [
                          Text(
                            'आइत',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'सोम',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'मङ्गल',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'बुध',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'बिही',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            'शुक्र',
                            style: TextStyle(fontWeight: FontWeight.bold),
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
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 7,
                              childAspectRatio: 1.2,
                            ),
                        itemCount: totalCells,
                        itemBuilder: (context, index) {
                          NepaliDateTime currentDate;
                          bool isOutsideMonth = false;

                          if (index < firstWeekOffset) {
                            currentDate = NepaliDateTime(
                              prevMonth.year,
                              prevMonth.month,
                              daysInPrevMonth - firstWeekOffset + index + 1,
                            );
                            isOutsideMonth = true;
                          } else if (index < firstWeekOffset + daysInMonth) {
                            currentDate = NepaliDateTime(
                              _focusedDay.year,
                              _focusedDay.month,
                              index - firstWeekOffset + 1,
                            );
                          } else {
                            final nextMonth = NepaliDateTime(
                              _focusedDay.year,
                              _focusedDay.month + 1 > 12
                                  ? 1
                                  : _focusedDay.month + 1,
                              1,
                            );
                            currentDate = NepaliDateTime(
                              nextMonth.year,
                              nextMonth.month,
                              index - (firstWeekOffset + daysInMonth) + 1,
                            );
                            isOutsideMonth = true;
                          }

                          final isSelected =
                              _selectedDay != null &&
                              _selectedDay!.year == currentDate.year &&
                              _selectedDay!.month == currentDate.month &&
                              _selectedDay!.day == currentDate.day;

                          final hasData =
                              widget.hasEventForDay?.call(currentDate) ?? false;

                          final isHoliday = widget.holidays.any((h) {
                            try {
                              final parts = h.date.split('/');
                              final y = int.parse(parts[0]);
                              final m = int.parse(parts[1]);
                              final d = int.parse(parts[2]);
                              final bsDate = NepaliDateTime(y, m, d);
                              return bsDate.year == currentDate.year &&
                                  bsDate.month == currentDate.month &&
                                  bsDate.day == currentDate.day;
                            } catch (_) {
                              return false;
                            }
                          });

                          Color? getHolidayColor(NepaliDateTime currentDate) {
                            for (final h in widget.holidays) {
                              try {
                                final parts = h.date.split('/');
                                final y = int.parse(parts[0]);
                                final m = int.parse(parts[1]);
                                final d = int.parse(parts[2]);
                                final bsDate = NepaliDateTime(y, m, d);
                                if (bsDate.year == currentDate.year &&
                                    bsDate.month == currentDate.month &&
                                    bsDate.day == currentDate.day) {
                                  switch (h.type) {
                                    case 1:
                                      return Colors.red;
                                    default:
                                      return Colors.black;
                                  }
                                }
                              } catch (_) {}
                            }
                            return null;
                          }

                          final Color? holidayColor = getHolidayColor(
                            currentDate,
                          );
                          final weekday = currentDate.toDateTime().weekday;
                          final isSaturday = weekday == DateTime.saturday;

                          return GestureDetector(
                            onTap: () {
                              setState(() => _selectedDay = currentDate);
                              widget.onDateSelected?.call(currentDate);
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                color: isSelected
                                    ? Colors.blueAccent.withOpacity(0.2)
                                    : Colors.transparent,
                                border: Border.all(
                                  color: isSelected
                                      ? Colors.blue
                                      : Colors.grey.shade300,
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  Text(
                                    NepaliNumberFormat().format(
                                      currentDate.day,
                                    ),
                                    style: TextStyle(
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                      color: isOutsideMonth
                                          ? Colors.grey
                                          : isSaturday
                                          ? Colors.red
                                          : hasData
                                          ? Colors.green
                                          : holidayColor,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      const SizedBox(width: 4),
                                      // if (hasData && !isOutsideMonth)
                                      hasData && !isOutsideMonth
                                          ? CircleAvatar(
                                              radius: 3,
                                              backgroundColor: Colors.green,
                                            )
                                          : const SizedBox(width: 6, height: 6),
                                      // const SizedBox(width: 4),
                                      Spacer(),
                                      Text(
                                        '${currentDate.toDateTime().day}',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: holidayColor,
                                        ),
                                      ),
                                      const SizedBox(width: 4),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

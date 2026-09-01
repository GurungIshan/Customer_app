import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/utils/drawer.dart';
import 'package:mero_din_app/core/utils/nepali_calender.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/features/RemainderInfo/domain/entities/remainder_info_entity.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_bloc.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_event.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/bloc/remainder_info_state.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/pages/add_remainder_info_form.dart';
import 'package:mero_din_app/features/RemainderInfo/presentation/widgets/remainder_list_view_widget.dart';

import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_bloc.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_event.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_state.dart';

import 'package:mero_din_app/features/profile/presentation/widgets/current_user_avatar.dart';

import 'package:nepali_utils/nepali_utils.dart';
import 'package:intl/intl.dart';

@RoutePage()
class RemainderInfoPage extends StatefulWidget {
  const RemainderInfoPage({super.key, required this.currentTeamInfo});
  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  State<RemainderInfoPage> createState() => _RemainderInfoPageState();
}

class _RemainderInfoPageState extends State<RemainderInfoPage> {
  late NepaliDateTime _selectedDay;
  NepaliDateTime _focusedMonth = NepaliDateTime.now();

  @override
  void initState() {
    super.initState();
    _selectedDay = NepaliDateTime.now();
    _loadCallssForMonth(_selectedDay);
    context.read<StandardDateBloc>().add(LoadLocalStandardDatesEvent());
  }

  void _loadCallssForMonth(NepaliDateTime date) {
    final fromNepali = NepaliDateTime(date.year, date.month, 1);
    final toNepali = NepaliDateTime(date.year, date.month, _daysInMonth(date));

    final fromDateString = NepaliDateFormat('yyyy-MM-dd').format(fromNepali);
    final toDateString = NepaliDateFormat('yyyy-MM-dd').format(toNepali);
    context.read<RemainderInfoBloc>().add(
      LoadRemainderInfos(
        fromDateString,
        toDateString,
        widget.currentTeamInfo.teamInfoID,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Reminders'),
        actions: [CurrentUserAvatar(radius: 22), SizedBox(width: 10)],
      ),
      drawer: AppDrawer(currentTeamInfo: widget.currentTeamInfo),
      body: BlocBuilder<StandardDateBloc, StandardDateState>(
        builder: (context, holidayState) {
          return BlocConsumer<RemainderInfoBloc, RemainderInfoState>(
            builder: (context, remainderInfostate) {
              final remainderInfos =
                  remainderInfostate is GetRemainderInfoLoaded
                  ? remainderInfostate.remainderInfos
                  : <RemainderInfoGroupEntity>[];
              final holidays = holidayState is StandardDateLoaded
                  ? holidayState.dates
                  : <StandardDateEntity>[];

              return SingleChildScrollView(
                child: Column(
                  children: [
                    // Calendar Widget
                    NepaliCalendarWidget(
                      // Callss: Callss,
                      holidays: holidays,
                      onDateSelected: (date) {
                        setState(() {
                          _selectedDay = date;
                        });
                      },
                      onMonthChanged: (focusedDay) {
                        setState(() {
                          _focusedMonth = NepaliDateTime(
                            focusedDay.year,
                            focusedDay.month,
                            1,
                          );
                        });
                        _loadCallssForMonth(focusedDay);
                      },
                      hasEventForDay: (day) {
                        return remainderInfos.any((group) {
                          try {
                            final parts = group.date.split('/');
                            final y = int.parse(parts[0]);
                            final m = int.parse(parts[1]);
                            final d = int.parse(parts[2]);
                            final bsDate = DateTime(y, m, d).toNepaliDateTime();
                            return bsDate.year == day.year &&
                                bsDate.month == day.month &&
                                bsDate.day == day.day;
                          } catch (_) {
                            return false;
                          }
                        });
                      },
                    ),

                    const SizedBox(height: 0),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(
                            left: 18,
                            right: 18,
                            top: 0,
                            bottom: 4,
                          ),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  margin: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 2,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color.fromARGB(
                                      255,
                                      255,
                                      255,
                                      255,
                                    ),
                                    border: Border.all(
                                      color: const Color(0xFF3E8F64),
                                      width: 1,
                                    ),
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withOpacity(0.25),
                                        spreadRadius: 2,
                                        blurRadius: 8,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            NepaliNumberFormat(
                                              language: Language.nepali,
                                            ).format(_selectedDay.day),
                                            style: const TextStyle(
                                              fontSize: 30,
                                              fontWeight: FontWeight.bold,
                                              color: Color(
                                                0xFF256C3E,
                                              ), // darker green for strong visibility
                                            ),
                                          ),
                                          SizedBox(width: 20),
                                          Text(
                                            NepaliDateFormat.E(
                                              Language.nepali,
                                            ).format(_selectedDay),
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 18,
                                              color: Color(0xFF1E824C),
                                              letterSpacing: 0.8,
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        "${NepaliDateFormat.MMMM(Language.nepali).format(_selectedDay)} "
                                        "${NepaliNumberFormat(language: Language.nepali).format(_selectedDay.year)}",
                                        style: const TextStyle(
                                          color: Color(0xFF5E5E5E),
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),

                                      const SizedBox(height: 2),
                                      // AD date
                                      Text(
                                        () {
                                          final adDate = _selectedDay
                                              .toDateTime();
                                          return DateFormat(
                                            'MMMM d, yyyy',
                                          ).format(adDate);
                                        }(),
                                        style: const TextStyle(
                                          color: Color(0xFF708090),
                                          fontSize: 15,
                                          fontStyle: FontStyle.italic,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(width: 20),

                        // const Spacer(),
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                shape: const RoundedRectangleBorder(
                                  borderRadius: BorderRadius.vertical(
                                    top: Radius.circular(24),
                                  ),
                                ),
                                builder: (context) => BottomRemainderForm(
                                  selectedDate: _selectedDay,
                                  teamInfoId:
                                      widget.currentTeamInfo.teamInfoID,
                                ),
                              );
                                                        },
                            icon: const Icon(Icons.add),
                            label: const Text("नयाँ Reminder"),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color.fromARGB(
                                255,
                                58,
                                139,
                                61,
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              textStyle: const TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                    ),
                    const SizedBox(height: 16),
                    // Selected Day Callss
                    ..._buildCallsListForSelectedDay(
                      remainderInfos,
                      holidays,
                    ),
                  ],
                ),
              );
            },
            listener: (BuildContext context, RemainderInfoState state) {
              if (state is RemainderInfoSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    backgroundColor: Colors.green,
                    content: Text('successfully'),
                  ),
                );

                _loadCallssForMonth(_focusedMonth);
              }

              if (state is RemainderInfoError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.red,
                    content: Text(state.message),
                  ),
                );
              }
            },
          );
        },
      ),
    );
  }

  List<Widget> _buildCallsListForSelectedDay(
    List<RemainderInfoGroupEntity> remainderInfos,
    List<StandardDateEntity> holidays,
  ) {
    final selectedRemainderInfos = <RemainderInfoEntity>[];
    for (var group in remainderInfos) {
      try {
        final parts = group.date.split('/');
        final y = int.parse(parts[0]);
        final m = int.parse(parts[1]);
        final d = int.parse(parts[2]);
        final bsDate = DateTime(y, m, d).toNepaliDateTime();

        if (bsDate.year == _selectedDay.year &&
            bsDate.month == _selectedDay.month &&
            bsDate.day == _selectedDay.day) {
          selectedRemainderInfos.addAll(group.remainderInfoList);
        }
      } catch (_) {}
    }

    final todayHolidays = holidays.where((h) {
      try {
        final parts = h.date.split('/');
        final y = int.parse(parts[0]);
        final m = int.parse(parts[1]);
        final d = int.parse(parts[2]);
        final bsDate = NepaliDateTime(y, m, d);
        return bsDate.year == _selectedDay.year &&
            bsDate.month == _selectedDay.month &&
            bsDate.day == _selectedDay.day;
      } catch (_) {
        return false;
      }
    }).toList();
    Color getHolidayColor(int type) {
      switch (type) {
        case 1:
          return Colors.red;
        case 2:
          return Colors.blue;
        case 3:
          return Colors.orange;
        case 4:
          return Colors.purple;
        default:
          return Colors.black;
      }
    }

    return [
      ...todayHolidays
          .where((h) {
            final parts = h.date.split('/');
            if (parts.length < 3) return false;
            final y = int.parse(parts[0]);
            final m = int.parse(parts[1]);
            final d = int.parse(parts[2]);
            final bs = NepaliDateTime(y, m, d);
            return bs.year == _selectedDay.year &&
                bs.month == _selectedDay.month &&
                bs.day == _selectedDay.day;
          })
          .map((h) {
            final color = getHolidayColor(h.type);
            return GestureDetector(
              onTap: () {
                context.router.push(
                  StandardDateDetailsRoute(standardDateEntity: h, color: color),
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                padding: EdgeInsets.all(12),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(width: 2, color: Colors.red),
                ),
                child: Column(
                  children: [
                    Text(
                      h.date,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 14,
                        color: Colors.black87,
                      ),
                    ),
                    Text(
                      h.title,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            );
          }),

      // Callss
      RemainderInfoListViewWidget(
        selectedEvents: selectedRemainderInfos,
        teamInfoID: widget.currentTeamInfo.teamInfoID,
      ),
    ];
  }
}

int _daysInMonth(NepaliDateTime date) {
  final nextMonth = NepaliDateTime(date.year, date.month + 1, 1);
  return nextMonth.subtract(const Duration(days: 1)).day;
}

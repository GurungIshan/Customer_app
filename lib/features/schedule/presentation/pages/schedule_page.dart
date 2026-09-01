import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/utils/drawer.dart';
import 'package:mero_din_app/core/utils/nepali_calender.dart';
import 'package:mero_din_app/core/router/app_router.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_bloc.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_event.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_state.dart';
import 'package:mero_din_app/features/profile/presentation/widgets/current_user_avatar.dart';
import 'package:mero_din_app/features/schedule/domain/entities/get_schedule_entity.dart';
import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_bloc.dart';
import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_event.dart';
import 'package:mero_din_app/features/schedule/presentation/bloc/schedule_state.dart';
import 'package:mero_din_app/features/schedule/presentation/pages/add_schedule_form.dart';
import 'package:mero_din_app/features/schedule/presentation/widgets/copy_schedule.dart';
import 'package:nepali_date_picker/nepali_date_picker.dart';
import 'package:nepali_utils/nepali_utils.dart';
// ignore: depend_on_referenced_packages
import 'package:intl/intl.dart';

@RoutePage()
class SchedulePage extends StatefulWidget {
  const SchedulePage({super.key, required this.currentTeamInfo});
  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  State<SchedulePage> createState() => _SchedulePageState();
}

class _SchedulePageState extends State<SchedulePage> {
  late NepaliDateTime _selectedDay;
  NepaliDateTime _focusedMonth = NepaliDateTime.now();

  @override
  void initState() {
    super.initState();
    _selectedDay = NepaliDateTime.now();
    _loadSchedulesForMonth(_selectedDay);
    context.read<StandardDateBloc>().add(LoadLocalStandardDatesEvent());
  }

  void _loadSchedulesForMonth(NepaliDateTime date) {
    final fromNepali = NepaliDateTime(date.year, date.month, 1);
    final toNepali = NepaliDateTime(date.year, date.month, _daysInMonth(date));

    final fromDateString = NepaliDateFormat('yyyy-MM-dd').format(fromNepali);
    final toDateString = NepaliDateFormat('yyyy-MM-dd').format(toNepali);

    context.read<ScheduleBloc>().add(
      LoadSchedules(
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
        // automaticallyImplyLeading: false,
        title: const Text('My Schedule'),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: CurrentUserAvatar(radius: 20),
          ),
        ],
      ),
      drawer: AppDrawer(currentTeamInfo: widget.currentTeamInfo),
      body: BlocBuilder<StandardDateBloc, StandardDateState>(
        builder: (context, holidayState) {
          return BlocConsumer<ScheduleBloc, ScheduleState>(
            builder: (context, scheduleState) {
              final schedules = scheduleState is GetScheduleLoaded
                  ? scheduleState.schedules
                  : <ScheduleGroupEntity>[];

              final holidays = holidayState is StandardDateLoaded
                  ? holidayState.dates
                  : <StandardDateEntity>[];

              return SingleChildScrollView(
                child: Column(
                  children: [
                    // Calendar Widget
                    NepaliCalendarWidget(
                      // schedules: schedules,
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
                        _loadSchedulesForMonth(focusedDay);
                      },
                      hasEventForDay: (day) {
                        return schedules.any((group) {
                          try {
                            final parts = group.date.split('/');
                            final y = int.parse(parts[0]);
                            final m = int.parse(parts[1]);
                            final d = int.parse(parts[2]);
                            final bsDate = DateTime(y, m, d).toNepaliDateTime();
                            return bsDate.year == day.year &&
                                bsDate.month == day.month &&
                                bsDate.day == day.day &&
                                group.schedules.isNotEmpty;
                          } catch (_) {
                            return false;
                          }
                        });
                      },
                    ),

                    // const SizedBox(height: ),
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
                                    children: [
                                      // Top section with day number and day name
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
                                              color: Color(0xFF256C3E),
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

                                      // Nepali month and year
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
                        ElevatedButton.icon(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (_) => Material(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(16),
                                ),
                                child: BottomScheduleForm(
                                  selectedDate: _selectedDay,
                                  teamInfoId: widget.currentTeamInfo.teamInfoID,
                                ),
                              ),
                            );
                          },
                          icon: const Icon(Icons.add, color: Colors.white),
                          label: const Text(
                            "नयाँ  Schedule ", //तालिका
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color.fromARGB(
                              255,
                              58,
                              139,
                              61,
                            ), // optional custom color
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),
                      ],
                    ),
                    const SizedBox(height: 10),
                    // Selected Day Schedules
                    ..._buildScheduleListForSelectedDay(
                      schedules,
                      holidays,
                      widget.currentTeamInfo.teamInfoID,
                    ),
                  ],
                ),
              );
            },
            listener: (BuildContext context, ScheduleState state) {
              if (state is ScheduleSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    backgroundColor: Colors.green,
                    content: Text('successfully'),
                  ),
                );

                _loadSchedulesForMonth(_focusedMonth);
              }

              if (state is ScheduleError) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    backgroundColor: Colors.red,
                    content: Text(state.message),
                  ),
                );

                _loadSchedulesForMonth(_focusedMonth);
              }
            },
          );
        },
      ),
    );
  }

  List<Widget> _buildScheduleListForSelectedDay(
    List<ScheduleGroupEntity> schedules,
    List<StandardDateEntity> holidays,
    int teamInfoID,
  ) {
    final selectedSchedules = <GetScheduleEntity>[];
    for (var group in schedules) {
      try {
        final parts = group.date.split('/');
        final y = int.parse(parts[0]);
        final m = int.parse(parts[1]);
        final d = int.parse(parts[2]);
        final bsDate = DateTime(y, m, d).toNepaliDateTime();

        if (bsDate.year == _selectedDay.year &&
            bsDate.month == _selectedDay.month &&
            bsDate.day == _selectedDay.day) {
          selectedSchedules.addAll(group.schedules);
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
                margin: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
                padding: EdgeInsets.all(12),
                width: double.infinity,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(width: 2, color: color),
                ),
                child: Column(
                  children: [
                    Text(
                      h.date,
                      style: const TextStyle(
                        fontWeight: FontWeight.normal,
                        fontSize: 16,
                        color: Colors.black87,
                      ),
                    ),
                    const SizedBox(height: 8),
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

      // Schedules
      ...selectedSchedules.map(
        (s) => Card(
          elevation: 4,
          margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.white, Colors.grey.shade50],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 12,
              ),
              leading: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.green.shade400, Colors.green.shade600],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.green.shade200,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  Icons.event_available,
                  color: Colors.white,
                  size: 22,
                ),
              ),

              title: Text(
                s.title,
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 18,
                  color: Colors.black87,
                ),
              ),
              subtitle: Container(
                margin: EdgeInsets.only(top: 10),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      s.description,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.black54,
                        fontWeight: FontWeight.w500,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    SizedBox(height: 10),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(
                          color: const Color.fromARGB(255, 130, 164, 192),
                        ),
                      ),
                      child: Text(
                        "Time: ${s.scheduleTime}",
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.blue.shade800,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              trailing: CustomePopMenu(data: s, teamInfoID: teamInfoID),
            ),
          ),
        ),
      ),
    ];
  }
}

class CustomePopMenu extends StatelessWidget {
  const CustomePopMenu({
    super.key,
    required this.data,
    required this.teamInfoID,
  });
  final GetScheduleEntity data;
  final int teamInfoID;

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      icon: Icon(Icons.more_vert),
      onSelected: (value) async {
        if (value == 'edit') {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => Material(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: BottomScheduleForm(
                selectedDate: parseNepaliDate(data.scheduleDate),
                data: data,
                teamInfoId: teamInfoID,
              ),
            ),
          );
        } else if (value == 'delete') {
          final bool? confirmDelete = await showDialog<bool>(
            context: context,
            builder: (context) => const ConfirmDeleteDialog(),
          );

          if (confirmDelete == true) {
            if (!context.mounted) return;
            context.read<ScheduleBloc>().add(DeleteSchedule(data.id));
          }
        } else if (value == 'copy') {
          final DateTime adDate = DateTime.parse(
            data.scheduleDate.replaceAll('/', '-'),
          );
          final NepaliDateTime dateTime = adDate.toNepaliDateTime();
          final pickedDate = await showNepaliDatePicker(
            context: context,
            initialDate: dateTime,
            firstDate: NepaliDateTime(1970, 2, 5),
            lastDate: NepaliDateTime(2250, 11, 6),
            initialDatePickerMode: DatePickerMode.day,
          );
          if (pickedDate != null) {
            final NepaliDateTime nepaliDate = pickedDate;

            if (!context.mounted) return;
            copySchedule(context, data, nepaliDate, teamInfoID);
          }
        }
      },
      itemBuilder: (BuildContext context) => [
        PopupMenuItem(value: 'edit', child: Text('Edit')),
        PopupMenuItem(value: 'delete', child: Text('Delete')),
        PopupMenuItem(value: 'copy', child: Text('Copy')),
      ],
    );
  }
}

class ConfirmDeleteDialog extends StatelessWidget {
  final String title;
  final String message;

  const ConfirmDeleteDialog({
    super.key,
    this.title = 'Confirm Delete',
    this.message = 'Are you sure you want to delete this schedule?',
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(title),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context, false),
          child: const Text('No'),
        ),
        ElevatedButton(
          onPressed: () => Navigator.pop(context, true),
          style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
          child: const Text('Yes'),
        ),
      ],
    );
  }
}

NepaliDateTime parseNepaliDate(String date) {
  // Expecting format: "yyyy/MM/dd"
  final parts = date.split('/');
  if (parts.length != 3) throw FormatException('Invalid date format');

  final year = int.parse(parts[0]);
  final month = int.parse(parts[1]);
  final day = int.parse(parts[2]);

  return NepaliDateTime(year, month, day);
}

int _daysInMonth(NepaliDateTime date) {
  final nextMonth = NepaliDateTime(date.year, date.month + 1, 1);
  return nextMonth.subtract(const Duration(days: 1)).day;
}

import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mero_din_app/core/utils/drawer.dart';
import 'package:mero_din_app/core/utils/nepali_calender.dart';
import 'package:mero_din_app/features/currentTeamInfo/domain/entities/current_team_info_entity.dart';
import 'package:mero_din_app/features/event/domain/entities/get_event_entity.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_bloc.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_event.dart';
import 'package:mero_din_app/features/event/presentation/bloc/event_state.dart';
import 'package:mero_din_app/features/event/presentation/pages/add_event_form.dart';
// import 'package:mero_din_app/features/event/presentation/pages/event_detail.dart';
import 'package:mero_din_app/features/event/presentation/widgets/event_list_view_widget.dart';
import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_bloc.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_event.dart';
import 'package:mero_din_app/features/holidays/presentation/bloc/standard_date_state.dart';
import 'package:mero_din_app/features/holidays/presentation/pages/standard_date_details.dart';
import 'package:mero_din_app/features/profile/presentation/widgets/current_user_avatar.dart';
import 'package:intl/intl.dart';
import 'package:nepali_utils/nepali_utils.dart';

@RoutePage()
class EventPage extends StatefulWidget {
  const EventPage({super.key, required this.currentTeamInfo});
  final CurrentTeamInfoEntity currentTeamInfo;

  @override
  State<EventPage> createState() => _EventPageState();
}

class _EventPageState extends State<EventPage> {
  late NepaliDateTime _selectedDay;
  NepaliDateTime _focusedMonth = NepaliDateTime.now();

  @override
  void initState() {
    super.initState();
    _selectedDay = NepaliDateTime.now();
    _loadEventsForMonth(_selectedDay);
    context.read<StandardDateBloc>().add(LoadLocalStandardDatesEvent());
  }

  void _loadEventsForMonth(NepaliDateTime date) {
    final fromNepali = NepaliDateTime(date.year, date.month, 1);
    final toNepali = NepaliDateTime(date.year, date.month, _daysInMonth(date));

    final fromDateString = NepaliDateFormat('yyyy-MM-dd').format(fromNepali);
    final toDateString = NepaliDateFormat('yyyy-MM-dd').format(toNepali);

    context.read<EventBloc>().add(
      LoadEvents(
        fromDateString,
        toDateString,
        widget.currentTeamInfo.teamInfoID,
      ),
    );
  }

  int _daysInMonth(NepaliDateTime date) {
    final nextMonth = NepaliDateTime(date.year, date.month + 1, 1);
    return nextMonth.subtract(const Duration(days: 1)).day;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Event'),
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
          return BlocConsumer<EventBloc, EventState>(
            builder: (context, eventState) {
              final events = eventState is GetEventLoaded
                  ? eventState.events
                  : <EventGroupEntity>[];

              final holidays = holidayState is StandardDateLoaded
                  ? holidayState.dates
                  : <StandardDateEntity>[];

              return SingleChildScrollView(
                child: Column(
                  children: [
                    // Calendar Widget
                    NepaliCalendarWidget(
                      // schedules: events,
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
                        _loadEventsForMonth(focusedDay);
                      },
                      hasEventForDay: (day) {
                        return events.any((group) {
                          try {
                            final parts = group.date.split('/');
                            final y = int.parse(parts[0]);
                            final m = int.parse(parts[1]);
                            final d = int.parse(parts[2]);
                            final bsDate = DateTime(y, m, d).toNepaliDateTime();
                            return bsDate.year == day.year &&
                                bsDate.month == day.month &&
                                bsDate.day == day.day &&
                                group.events.isNotEmpty;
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
                        ElevatedButton.icon(
                          onPressed: () {
                            showModalBottomSheet(
                              context: context,
                              isScrollControlled: true,
                              builder: (_) => Material(
                                borderRadius: const BorderRadius.vertical(
                                  top: Radius.circular(16),
                                ),
                                child: BottomEventForm(
                                  selectedDate: _selectedDay,
                                  teamInfoId:
                                      widget.currentTeamInfo.teamInfoID,
                                ),
                              ),
                            );
                                                    },
                          icon: const Icon(Icons.add),
                          label: const Text("नयाँ Event "),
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
                              borderRadius: BorderRadius.circular(10),
                            ),
                            textStyle: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                      ],
                    ),

                    const SizedBox(height: 10),

                    // Selected Day Schedules
                    ..._buildEventListForSelectedDay(
                      events,
                      holidays,
                      widget.currentTeamInfo.teamInfoID,
                    ),
                  ],
                ),
              );
            },
            listener: (BuildContext context, EventState state) {
              if (state is EventSuccess) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    backgroundColor: Colors.green,
                    content: Text('successfully'),
                  ),
                );

                _loadEventsForMonth(_focusedMonth);
              }

              if (state is EventError) {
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

  List<Widget> _buildEventListForSelectedDay(
    List<EventGroupEntity> events,
    List<StandardDateEntity> holidays,
    int teamInfoID,
  ) {
    final selectedEvents = <GetEventEntity>[];
    for (var group in events) {
      try {
        final parts = group.date.split('/');
        final y = int.parse(parts[0]);
        final m = int.parse(parts[1]);
        final d = int.parse(parts[2]);
        final bsDate = DateTime(y, m, d).toNepaliDateTime();

        if (bsDate.year == _selectedDay.year &&
            bsDate.month == _selectedDay.month &&
            bsDate.day == _selectedDay.day) {
          selectedEvents.addAll(group.events);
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
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => StandardDateDetailsPage(
                      standardDateEntity: h,
                      color: color,
                    ),
                  ),
                );
              },
              child: Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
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

      // Events
      EventListViewWidget(
        selectedEvents: selectedEvents,
        teamInfoID: teamInfoID,
      ),
    ];
  }
}

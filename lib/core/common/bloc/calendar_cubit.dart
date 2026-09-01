import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nepali_utils/nepali_utils.dart';

class CalendarCubit extends Cubit<NepaliDateTime> {
  CalendarCubit() : super(NepaliDateTime.now());

  void selectDay(NepaliDateTime date) => emit(date);

  void goToNextMonth() {
    int year = state.year;
    int month = state.month + 1;
    if (month > 12) {
      month = 1;
      year++;
    }
    emit(NepaliDateTime(year, month, 1));
  }

  void goToPreviousMonth() {
    int year = state.year;
    int month = state.month - 1;
    if (month < 1) {
      month = 12;
      year--;
    }
    emit(NepaliDateTime(year, month, 1));
  }
}

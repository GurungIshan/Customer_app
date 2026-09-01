import 'package:mero_din_app/features/holidays/domain/entities/standard_data_entity.dart';

abstract class StandardDateState {}

class StandardDateInitial extends StandardDateState {}

class StandardDateLoading extends StandardDateState {}

class StandardDateLoaded extends StandardDateState {
  final List<StandardDateEntity> dates;
  StandardDateLoaded(this.dates);
}

class StandardDateError extends StandardDateState {
  final String message;
  StandardDateError(this.message);
}

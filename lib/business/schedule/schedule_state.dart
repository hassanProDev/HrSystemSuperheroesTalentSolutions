part of 'schedule_cubit.dart';

@immutable
sealed class ScheduleState {}

final class ScheduleInitial extends ScheduleState {}

final class AddScheduleSuccess extends ScheduleState {
  final String message;

  AddScheduleSuccess(this.message);
}

final class AddScheduleFailure extends ScheduleState {
  final String error;

  AddScheduleFailure(this.error);
}

final class AddScheduleLoading extends ScheduleState {}

final class GetAllScheduleLoading extends ScheduleState {}
final class GetAllScheduleSuccess extends ScheduleState {
  final String message;
  List<Schedule>schedules=[];
  GetAllScheduleSuccess({required this.message,required this.schedules});
}
final class GetAllScheduleFailure extends ScheduleState {
  final String error;
  GetAllScheduleFailure(this.error);
}



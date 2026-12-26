part of 'recruiter_cubit.dart';

@immutable
sealed class RecruiterState {}

final class RecruiterInitial extends RecruiterState {}

final class AddRecruiterSuccess extends RecruiterState {}

final class AddRecruiterFailure extends RecruiterState {
  final String message;

  AddRecruiterFailure(this.message);
}

final class AddRecruiterLoaded extends RecruiterState {}

final class GetAllRecruiterSuccess extends RecruiterState {
  List<Recruiter> allRecruiters=[];
  final String message;

  GetAllRecruiterSuccess({required this.allRecruiters,required this.message});
}

final class GetAllRecruiterFailure extends RecruiterState {
  final String error;
  GetAllRecruiterFailure(this.error);
}

final class GetAllRecruiterLoaded extends RecruiterInitial{}
final class SelectRecruiter extends RecruiterInitial{}

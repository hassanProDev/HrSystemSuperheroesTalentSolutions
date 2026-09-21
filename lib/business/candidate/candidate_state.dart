part of 'candidate_cubit.dart';

@immutable
sealed class CandidateState {}

final class CandidateInitial extends CandidateState {}
final class AddCandidateSuccess extends CandidateState {}
final class AddCandidateFailure extends CandidateState {
  final String error;
  AddCandidateFailure(this.error);
}
final class AddCandidateLoaded extends CandidateState {}
final class GetCandidatesSuccess extends CandidateState {
  final String message;
  final List<CandidateModel>candidates;
  GetCandidatesSuccess({required this.candidates,required this.message});
}
final class GetCandidatesFailure extends CandidateState {
  final String message;
  GetCandidatesFailure(this.message);
}
final class GetCandidatesLoaded extends CandidateState {}



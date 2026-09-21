part of 'team_leader_cubit.dart';

@immutable
sealed class TeamLeaderState {}

final class TeamLeaderInitial extends TeamLeaderState {}
final class AddTeamLeaderFailure extends TeamLeaderState {

  final String error;
  AddTeamLeaderFailure(this.error);

}
final class AddTeamLeaderSuccess extends TeamLeaderState {
  final String message;
  AddTeamLeaderSuccess({required this.message});
}
final class AddTeamLeaderLoaded extends TeamLeaderState {}


final class GetTeamLeaderFailure extends TeamLeaderState {

  final String error;
  GetTeamLeaderFailure(this.error);

}
final class GetTeamLeaderSuccess extends TeamLeaderState {
  final String message;
  List<TeamLeader> leaders=[];
  GetTeamLeaderSuccess({required this.message,required this.leaders});
}
final class GetTeamLeaderLoaded extends TeamLeaderState {}

final class GetManagerSuccess extends  TeamLeaderState{
  final String message;
  GetManagerSuccess(this.message);
}final class GetManagerFailure extends  TeamLeaderState{
 final  String error;
  GetManagerFailure(this.error);
}
final class GetManagerLoading extends  TeamLeaderState{

}

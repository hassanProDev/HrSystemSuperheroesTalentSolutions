part of 'unit_manager_cubit.dart';

@immutable
sealed class UnitManagerState {}

final class UnitManagerInitial extends UnitManagerState {}
final class AddUnitManagerLoading extends UnitManagerState {}
final class AddUnitManagerSuccess extends UnitManagerState {}
final class AddUnitManagerFailure extends UnitManagerState {
  final String error;
  AddUnitManagerFailure(this.error);
}final class GetAllUnitManagersLoading extends UnitManagerState {}
final class GetAllUnitManagersSuccess extends UnitManagerState {
  List<UnitManger> managers;
 GetAllUnitManagersSuccess(this.managers );
}
final class GetAllUnitManagersFailure extends UnitManagerState {
  final String error;
  GetAllUnitManagersFailure(this.error);
}
final class ManagerSelected extends UnitManagerState{
  final UnitManger unitManager;
   ManagerSelected(this.unitManager);
}

part of 'partner_cubit.dart';

@immutable
sealed class PartnerState {}

final class PartnerInitial extends PartnerState {}
final class AddPartnerSuccess extends PartnerState {
  String message;
  AddPartnerSuccess(this.message);
}
final class AddPartnerLoading extends PartnerState {}
final class AddPartnerFailure extends PartnerState {
  String error;
  AddPartnerFailure(this.error);
}

final class GetPartnerSuccess extends PartnerState {
  String message;

  GetPartnerSuccess(this.message);
}

final class GetPartnerLoading extends PartnerState {}

final class GetPartnerFailure extends PartnerState {
  String error;

  GetPartnerFailure(this.error);
}

final class GetAllPartnerSuccess extends PartnerState {
  List<PartnerModel> partners;
  String message;

  GetAllPartnerSuccess({required this.message, required this.partners});
}

final class GetAllPartnerLoading extends PartnerState {}

final class GetAllPartnerFailure extends PartnerState {
  String error;

  GetAllPartnerFailure(this.error);
}

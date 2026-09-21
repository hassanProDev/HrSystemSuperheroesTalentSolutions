part of 'partner_cubit.dart';

@immutable
sealed class PartnerState {}

final class PartnerInitial extends PartnerState {}
final class AddPartnerSuccess extends PartnerState {
  final String message;
  AddPartnerSuccess(this.message);
}
final class AddPartnerLoading extends PartnerState {}
final class AddPartnerFailure extends PartnerState {
  final String error;
  AddPartnerFailure(this.error);
}

final class GetPartnerSuccess extends PartnerState {
  final String message;

  GetPartnerSuccess(this.message);
}

final class GetPartnerLoading extends PartnerState {}

final class GetPartnerFailure extends PartnerState {
  final String error;

  GetPartnerFailure(this.error);
}

final class GetAllPartnerSuccess extends PartnerState {
  List<PartnerModel> partners;
  final String message;

  GetAllPartnerSuccess({required this.message, required this.partners});
}

final class GetAllPartnerLoading extends PartnerState {}

final class GetAllPartnerFailure extends PartnerState {
  final String error;

  GetAllPartnerFailure(this.error);
}

part of 'job_offer_cubit.dart';

@immutable
sealed class JobOfferState {}

final class JobOfferInitial extends JobOfferState {}

final class GetJobOfferLoading extends JobOfferState {}

final class GetJobOfferSuccess extends JobOfferState {
  final String message;

  GetJobOfferSuccess(this.message);
}

final class GetJobOfferFailure extends JobOfferState {
  final String error;

  GetJobOfferFailure(this.error);
}

final class AddJobOfferSuccess extends JobOfferState {
  final String message;

  AddJobOfferSuccess(this.message);
}

final class AddJobOfferLoading extends JobOfferState {}

final class AddJobOfferFailure extends JobOfferState {
  final String error;

  AddJobOfferFailure(this.error);
}

final class GetAllJobOfferLoading extends JobOfferState {}

final class GetAllJobOfferFailure extends JobOfferState {
  final String error;
  GetAllJobOfferFailure(this.error);
}

final class GetAllJobOfferSuccess extends JobOfferState {
  List<JobOfferModel> allJobOffers;
  final String message;

  GetAllJobOfferSuccess({required this.message, required this.allJobOffers});
}

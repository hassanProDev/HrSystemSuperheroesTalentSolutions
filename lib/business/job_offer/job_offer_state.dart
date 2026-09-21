part of 'job_offer_cubit.dart';

@immutable
sealed class JobOfferState {}

final class JobOfferInitial extends JobOfferState {}

final class GetJobOfferLoading extends JobOfferState {}

final class GetJobOfferSuccess extends JobOfferState {
  String message;

  GetJobOfferSuccess(this.message);
}

final class GetJobOfferFailure extends JobOfferState {
  String error;

  GetJobOfferFailure(this.error);
}

final class AddJobOfferSuccess extends JobOfferState {
  String message;

  AddJobOfferSuccess(this.message);
}

final class AddJobOfferLoading extends JobOfferState {}

final class AddJobOfferFailure extends JobOfferState {
  String error;

  AddJobOfferFailure(this.error);
}

final class GetAllJobOfferLoading extends JobOfferState {}

final class GetAllJobOfferFailure extends JobOfferState {
  String error;
  GetAllJobOfferFailure(this.error);
}

final class GetAllJobOfferSuccess extends JobOfferState {
  List<JobOfferModel> allJobOffers;
  String message;

  GetAllJobOfferSuccess({required this.message, required this.allJobOffers});
}

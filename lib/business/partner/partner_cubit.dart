import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:superheros/data/entity/partner.dart';
import 'package:superheros/data/firebase_data/partner_firebase.dart';
import 'package:superheros/data/model/partner_model.dart';

part 'partner_state.dart';

class PartnerCubit extends Cubit<PartnerState> {
  PartnerCubit() : super(PartnerInitial());

  PartnerFirebase partnerFire = PartnerFirebase();
  List<PartnerModel> allPartners = [];
  List<PartnerModel> filter = [];

  void addPartner(PartnerModel partner) {
    emit(AddPartnerLoading());
    try {
      partnerFire.addPartner(partner);
      emit(AddPartnerSuccess("partner added success"));
    } on Exception catch (e) {
      emit(AddPartnerFailure(e.toString()));
    }
  }

  void getAllPartners() {
    emit(GetAllPartnerLoading());

    try {
      partnerFire.getAllPartners().listen((v) {
        allPartners = v.docs.map((e) => e.data()).toList();
        emit(
          GetAllPartnerSuccess(
            message: "get all partners success",
            partners: allPartners,
          ),
        );
      });
    } on Exception catch (e) {
      emit(GetAllPartnerFailure(e.toString()));
    }
  }

  void searchPartner(String query) {
    final searchQuery = query.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      filter = List.from(allPartners);
    } else {
      filter = allPartners.where((schedule) {
        return schedule.name.toLowerCase().contains(searchQuery);
      }).toList();
    }
  }

  PartnerModel? selectedPartner;

  void selectPartner(PartnerModel partner) {
    selectedPartner = partner;
  }
}

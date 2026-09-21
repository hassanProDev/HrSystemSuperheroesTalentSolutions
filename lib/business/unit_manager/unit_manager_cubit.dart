import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/data/firebase_data/unit_manager_firebase.dart';
import 'package:superheros/data/model/unit_manager_model.dart';

part 'unit_manager_state.dart';

class UnitManagerCubit extends Cubit<UnitManagerState> {
  UnitManagerCubit() : super(UnitManagerInitial()) ;

  UnitManagerFirebase unitManagerFirebase = UnitManagerFirebase();

  List<UnitManger> allUnitManagers = [];
  List<UnitManger> filtered = [];

  Future<void> addManager(UnitManagerModel unitManager) async {
    try {
      emit(AddUnitManagerLoading());
      await unitManagerFirebase.addManager(unitManager);
      emit(AddUnitManagerSuccess());
    } on Exception catch (e) {
      emit(AddUnitManagerFailure(e.toString()));
    }
  }




  void getAllUnitManagers() {
    try {
      emit(GetAllUnitManagersLoading());
      unitManagerFirebase.getAllManagers().listen((v) {
        allUnitManagers =v.docs.map((e)=>e.data()).toList();
        filtered=List.from(allUnitManagers);
        emit(GetAllUnitManagersSuccess(managers: filtered,message: "fetch all managers success."));
      });
    } on Exception catch (e) {
      emit(GetAllUnitManagersFailure(e.toString()));
    }
  }
  void searchManagers(String query) {
    final searchQuery = query.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      filtered = List.from(allUnitManagers);
    } else {
      filtered = allUnitManagers.where((manager) {
        return manager.name.toLowerCase().contains(searchQuery) ||
            manager.mail.toLowerCase().contains(searchQuery) ||
            manager.phone.toLowerCase().contains(searchQuery);
      }).toList();
    }

    emit(GetAllUnitManagersSuccess(managers: filtered,message: "search success"));
  }

  UnitManger? selectedUnitManger;
  void selectedManager(UnitManger unitManager) {
    selectedUnitManger =unitManager;
  }

  UnitManagerModel? myAcc;
  void getMyAcc(String uid){
    emit(GetManagerLoading());
    try {
      unitManagerFirebase.getManager(uid).then((v){
        myAcc=v.docs.first.data();
        emit(GetManagerSuccess("get manager success"));
      });
    } on Exception catch (e) {
      emit(GetManagerFailure(e.toString()));
    }
  }
}

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/data/firebase_data/unit_manager_firebase.dart';
import 'package:superheros/data/model/unit_manager_model.dart';

part 'unit_manager_state.dart';

class UnitManagerCubit extends Cubit<UnitManagerState> {
  UnitManagerCubit() : super(UnitManagerInitial()){
    getAllUnitManagers();
  }
  UnitManagerFirebase unitManagerFirebase = UnitManagerFirebase();

  List<UnitManger> allUnitManagers = [];

  Future<void> addManager(UnitManagerModel unitManager) async {
    try {
      emit(AddUnitManagerLoading());
      await unitManagerFirebase.addManager(unitManager);
      emit(AddUnitManagerSuccess());
    } on Exception catch (e) {
      emit(AddUnitManagerFailure(e.toString()));
    }
  }
void changeSearchState(String v){
    List<UnitManger>filtered=allUnitManagers.where((e) {
      return e.name.toLowerCase().contains(v.toLowerCase()) ||
          e.mail.toLowerCase().contains(v.toLowerCase()) ||
          e.phone.contains(v);
    }).toList();

    emit(GetAllUnitManagersSuccess(filtered));
}
  void getAllUnitManagers() {
    try {
      emit(GetAllUnitManagersLoading());
      unitManagerFirebase.getAllManagers().listen((v) {
         v.docs.map((e) {
          return e.data();
        }).toList().forEach((e)=>allUnitManagers.add(e));
         print(allUnitManagers);
      });
      emit(GetAllUnitManagersSuccess(allUnitManagers));
    } on Exception catch (e) {
      emit(GetAllUnitManagersFailure(e.toString()));
    }
  }

  void selectedManager(UnitManger unitManager){
    emit(ManagerSelected(unitManager));
  }
}

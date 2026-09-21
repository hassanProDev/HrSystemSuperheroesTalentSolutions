import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:superheros/data/entity/schedule.dart';
import 'package:superheros/data/firebase_data/schedule_firebase.dart';
import 'package:superheros/data/model/schedule_model.dart';

part 'schedule_state.dart';

class ScheduleCubit extends Cubit<ScheduleState> {
  ScheduleCubit() : super(ScheduleInitial());

  ScheduleFirebase scheduleFirebase = ScheduleFirebase();

  List<Schedule> allSchedule=[];
  List<Schedule> filtered=[];
  void addSchedule(ScheduleModel schedule) {
    emit(AddScheduleLoading());
    try {
      scheduleFirebase.addSchedule(schedule);
      emit(AddScheduleSuccess("Schedule Added"));
    } catch (e) {
      emit(AddScheduleFailure(e.toString()));
    }
  }
  void getAllSchedules() {
    emit(GetAllScheduleLoading());
    try{
      scheduleFirebase.getAllSchedules().listen((v){
        allSchedule= v.docs.map((e)=>e.data()).toList();
        filtered= List.from(allSchedule);
        emit(GetAllScheduleSuccess(message: "Get All Schedule", schedules: filtered));
      });
    }catch(e){
      emit(GetAllScheduleFailure(e.toString()));
    }

  }

  void getMySchedules(String id ){
    emit(GetAllScheduleLoading());
    try{
      scheduleFirebase.getMySchedules(id).listen((v){
        allSchedule=v.docs.map((e)=>e.data()).toList();
        filtered=List.from(allSchedule);
        emit(GetAllScheduleSuccess(message: "Get All Schedule", schedules: filtered));
      });

    }catch(e){
      emit(GetAllScheduleFailure(e.toString()));
    }
  }
  void searchSchedule(String query) {
    final searchQuery = query.trim().toLowerCase();

    if (searchQuery.isEmpty) {
      filtered = List.from(allSchedule);
    } else {
      filtered = allSchedule.where((schedule) {
        return schedule.candidate.name.toLowerCase().contains(searchQuery) ||
            schedule.candidate .mail.toLowerCase().contains(searchQuery) ||
            schedule.candidate.phone.toLowerCase().contains(searchQuery);
      }).toList();
    }

    emit(
      GetAllScheduleSuccess(
        schedules: filtered,
        message: "search success",
      ),
    );
  }
}


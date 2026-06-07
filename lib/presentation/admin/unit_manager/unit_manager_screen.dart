import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/unit_manager/unit_manager_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/global_list_tile.dart';
import 'package:superheros/core/widgets/global_listview.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/data/entity/unit_manger.dart';
import 'package:superheros/route_manager.dart';


class UnitManagerScreen extends StatelessWidget {
   UnitManagerScreen({super.key});


  List<UnitManger> filtered = [];



  @override
  Widget build(BuildContext context) {final cubit=BlocProvider.of<UnitManagerCubit>(context);
    return BlocListener<UnitManagerCubit, UnitManagerState>(
  listener: (context, state) {
    // TODO: implement listener
    if(state is ManagerSelected){
      Navigator.pushNamed(context,RouteManager.unitManagerDetails);
    }
  },
  child: Scaffold(
      appBar: AppBar(title: const Text(AppString.unitManagers)),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 40.w),
        child: BlocBuilder<UnitManagerCubit, UnitManagerState>(
          builder: (context, state) {
            switch (state) {
              case GetAllUnitManagersLoading _:
                return Center(child: CircularProgressIndicator());
              case GetAllUnitManagersSuccess _:
                print("object---------");
                return Column(
                  children: [
                    SizedBox(height: 32.h),
                    GlobalSearch(
                      onChanged: (v) {
                      cubit.changeSearchState(v);
                      },
                    ),
                    SizedBox(height: 38.h),
                    GlobalListview(
                      widgets: List.generate(state.managers.length, (index) {
                        print("-------------------");
                        final v = state.managers[index];
                        return GlobalListTile(name: v.name, mail: v.mail,phone: v.phone,onTap: (context){
                          BlocProvider.of<UnitManagerCubit>(context).selectedManager(state.managers[index]);
                        },);
                      }),
                    ),
                  ],
                );
              case GetAllUnitManagersFailure _:
                return SizedBox();
              default:
                return SizedBox();
            }
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pushNamed(context, RouteManager.addUnitManager);
        },
        child: const Icon(Icons.add, color: Colors.white),
      ),
    ),
);
  }
}

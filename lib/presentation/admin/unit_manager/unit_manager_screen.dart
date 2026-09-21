import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/unit_manager/unit_manager_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/global_list_tile.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/route_manager.dart';

class UnitManagerScreen extends StatelessWidget {
  UnitManagerScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<UnitManagerCubit>().getAllUnitManagers();

    return BlocListener<UnitManagerCubit, UnitManagerState>(
      listener: (context, state) {
        if (state is ManagerSelected) {
          Navigator.pushNamed(context, RouteManager.unitManagerDetails);
        }
        if(state is GetAllUnitManagersSuccess ){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.blue,
              content: Text(state.message),
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: const Text(AppString.unitManagers)),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: BlocBuilder<UnitManagerCubit, UnitManagerState>(
            builder: (context, state) {

              if(state is GetAllUnitManagersLoading){
                return CircularProgressIndicator();
              }
              if(state is GetAllUnitManagersSuccess ){
                return Column(
                  children: [
                    SizedBox(height: 32.h),
                    GlobalSearch(
                      onChanged: (v){
                        context.read<UnitManagerCubit>().searchManagers(v);
                      },

                    ),
                    SizedBox(height: 38.h),
                    Expanded(
                      child: ListView.separated(
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 8.h),
                        itemCount: state.managers.length,
                        itemBuilder: (context, index) => GlobalListTile(
                          name: state.managers[index].name,
                          mail: state.managers[index].mail,
                          phone: state.managers[index].phone,
                          onTap: (context) {
                            context.read<UnitManagerCubit>().selectedManager(state.managers[index]);
                            Navigator.pushNamed(context, RouteManager.unitManagerDetails);
                          },
                        ),
                      ),
                    ),
                  ],
                );
              }
                return SizedBox(width:20,height:20,child: Card(color: Colors.red,),);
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


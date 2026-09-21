import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/recruiter/recruiter_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/global_list_tile.dart';
import 'package:superheros/core/widgets/global_listview.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/route_manager.dart';

class RecruiterScreen extends StatelessWidget {
  const RecruiterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    context.read<RecruiterCubit>().getAllRecruiter();
    return BlocListener<RecruiterCubit, RecruiterState>(
      listener: (context, state) {
        if(state is GetAllRecruiterSuccess){
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.blue,
              content: Text(state.message),
            ),
          );
        }

      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.recruiters)),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: BlocBuilder<RecruiterCubit, RecruiterState>(
            builder: (context, state) {
              if (state is GetAllRecruiterLoaded) {
                return CircularProgressIndicator();
              }
              if (state is GetAllRecruiterSuccess) {
                return Column(
                  children: [
                    SizedBox(height: 32.h),
                    GlobalSearch(
                      onChanged: (v){
                        context.read<RecruiterCubit>().searchRecruiter(v);
                      },
                    ),
                    SizedBox(height: 38.h),
                    Expanded(
                      child: ListView.separated(
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 8.h),
                        itemCount: state.allRecruiters.length,
                        itemBuilder: (context, index) =>
                            GlobalListTile(
                              name: state.allRecruiters[index].name,
                              mail: state.allRecruiters[index].mail,
                              phone: state.allRecruiters[index].phone,
                              onTap: (context){
                                context.read<RecruiterCubit>().selectRecruiter(state.allRecruiters[index]);
                                Navigator.pushNamed(context, RouteManager.recruiterDetails);
                              },
                            ),
                      ),
                    ),
                  ],
                );
              }
              return SizedBox();
            },
          ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.pushNamed(context, RouteManager.addRecruiter);
          },
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}

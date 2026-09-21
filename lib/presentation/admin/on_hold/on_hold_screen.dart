import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/candidate/candidate_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/global_list_tile.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/route_manager.dart';

class OnHoldScreen extends StatelessWidget {
  const OnHoldScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<CandidateCubit, CandidateState>(
      listener: (context, state) {},
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.onHold)),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 40.w),
          child: BlocBuilder<CandidateCubit, CandidateState>(
            builder: (context, state) {
              if (state is GetCandidatesLoaded) {
                return CircularProgressIndicator();
              }
              if (state is GetCandidatesSuccess) {
                return Column(
                  children: [
                    SizedBox(height: 32.h),
                    GlobalSearch(
                      onChanged: (v){
                        context.read<CandidateCubit>().searchOnHoldCandidates(v);
                      },
                    ),
                    SizedBox(height: 38.h),
                    Expanded(
                      child: ListView.separated(
                        separatorBuilder: (context, index) =>
                            SizedBox(height: 8.h),
                        itemCount: state.candidates.length,
                        itemBuilder: (context, index) => GlobalListTile(
                          name: state.candidates[index].name,
                          mail: state.candidates[index].mail,
                          phone: state.candidates[index].phone,
                          onTap: (context){
                            context.read<CandidateCubit>().selectOnHoldCandidate(state.candidates[index]);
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
            Navigator.pushNamed(context, RouteManager.addOnHold);
          },
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}

// List<GlobalListTile> onHold = [
//   GlobalListTile(
//     phone: "",
//     onTap: (context) {
//       Navigator.pushNamed(context, RouteManager.onHoldDetails);
//     },
//     name: "Hassan Ashraf Hassan Emam",
//     mail: "hassanashraf132001@gmail.com",
//     clientOrLang: "English - b2",
//     dateOrLocation: "Alex",
//   ),
// ];

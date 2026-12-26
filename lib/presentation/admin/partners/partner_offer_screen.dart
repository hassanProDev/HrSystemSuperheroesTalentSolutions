import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/job_offer/job_offer_cubit.dart';
import 'package:superheros/business/partner/partner_cubit.dart';
import 'package:superheros/core/app_font.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/color_manager.dart';
import 'package:superheros/core/widgets/global_drawer_btn.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/core/widgets/home_item.dart';
import 'package:superheros/route_manager.dart';

class PartnerOfferScreen extends StatelessWidget {
  const PartnerOfferScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<JobOfferCubit>();
    cubit.getAllOffers();
    return BlocListener<JobOfferCubit, JobOfferState>(
      listener: (context, state) {
        if (state is GetAllJobOfferSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.blue,
              content: Text(state.message),
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.offer)),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: BlocBuilder<JobOfferCubit, JobOfferState>(
            builder: (context, state) {
              if (state is GetAllJobOfferLoading) {
                return CircularProgressIndicator();
              }
              if (state is GetAllJobOfferSuccess) {
                return Column(
                  children: [
                    SizedBox(height: 32.h),
                    GlobalSearch(
                      onChanged: (v) {
                        cubit.searchOffer(v);
                      },
                    ),
                    SizedBox(height: 32.h),
                    Expanded(
                      child: GridView.builder(
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 36.w,
                          mainAxisSpacing: 18.h,
                        ),
                        itemCount: state.allJobOffers.length,
                        itemBuilder: (context, index) => HomeItem(
                          title: state.allJobOffers[index].name,
                          onTap: (context) {
                            cubit.selectOffer(state.allJobOffers[index]);
                            Navigator.pushNamed(context, RouteManager.offerDetails);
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
            Navigator.pushNamed(context, RouteManager.addOffer);
          },
          child: Icon(Icons.add, color: Colors.white),
        ),
        drawer: Drawer(
          child: Column(
            children: [
              SizedBox(height: 62.h),
              Text(AppString.status, style: AppFont.grey22),
              SizedBox(height: 20.h),
              GlobalDrawerBtn(
                text: AppString.active,
                onPressed: () {
                  Navigator.pop(context);
                  showDatePicker(
                    context: context,
                    firstDate: DateTime.now().add(Duration(days: -7)),
                    lastDate: DateTime.now().add(Duration(days: 730)),
                  );
                },
                color: ColorManager.activeGreenColor,
              ),
              GlobalDrawerBtn(
                text: AppString.onHold,
                onPressed: () {},
                color: ColorManager.redColor,
              ),
              SizedBox(height: 62.h),
              Text(AppString.setting, style: AppFont.grey22),
              SizedBox(height: 20.h),
              GlobalDrawerBtn(text: AppString.update, onPressed: () {}),
              GlobalDrawerBtn(
                text: AppString.delete,
                onPressed: () {},
                color: ColorManager.redColor,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

List<HomeItem> offers = [
  HomeItem(
    title: "English",
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.offerDetails);
    },
  ),
  HomeItem(title: "English chat", onTap: (context) {}),
  HomeItem(title: "Spanish", onTap: (context) {}),
  HomeItem(title: "German", onTap: (context) {}),
  HomeItem(title: "italy", onTap: (context) {}),
  HomeItem(title: "french", onTap: (context) {}),
];

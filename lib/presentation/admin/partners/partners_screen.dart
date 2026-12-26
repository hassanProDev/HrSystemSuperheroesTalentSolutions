import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/partner/partner_cubit.dart';
import 'package:superheros/core/app_string.dart';
import 'package:superheros/core/widgets/global_search.dart';
import 'package:superheros/core/widgets/home_item.dart';
import 'package:superheros/route_manager.dart';

class PartnersScreen extends StatelessWidget {
  const PartnersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<PartnerCubit>();
    cubit.getAllPartners();
    return BlocListener<PartnerCubit, PartnerState>(
      listener: (context, state) {
        if (state is GetAllPartnerSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              backgroundColor: Colors.blue,
              content: Text(state.message),
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(title: Text(AppString.partners)),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 30.w),
          child: BlocBuilder<PartnerCubit, PartnerState>(
            builder: (context, state) {
              if (state is GetAllPartnerLoading) {
                return CircularProgressIndicator();
              }
              if (state is GetAllPartnerSuccess) {
                return Column(
                  children: [
                    SizedBox(height: 32.h),
                    GlobalSearch(
                      onChanged: (v) {
                        cubit.searchPartner(v);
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
                        itemCount: state.partners.length,
                        itemBuilder: (context, index) => HomeItem(
                          title: state.partners[index].name,
                          onTap: (context) {
                            cubit.selectPartner(state.partners[index]);
                            Navigator.pushNamed(context, RouteManager.partnerOfferScreen);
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
            Navigator.pushNamed(context, RouteManager.addPartner);
          },
          child: Icon(Icons.add, color: Colors.white),
        ),
      ),
    );
  }
}

List<HomeItem> partners = [
  HomeItem(
    title: "TP",
    onTap: (context) {
      Navigator.pushNamed(context, RouteManager.partnerOfferScreen);
    },
  ),
  HomeItem(title: "O4U", onTap: (context) {}),
  HomeItem(title: "Outsourcing Skills", onTap: (context) {}),
  HomeItem(title: "Concentrix", onTap: (context) {}),
  HomeItem(title: "Leadbull", onTap: (context) {}),
  HomeItem(title: "TTC", onTap: (context) {}),
];

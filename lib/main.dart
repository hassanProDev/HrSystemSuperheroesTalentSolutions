import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:superheros/business/auth/auth_cubit.dart';
import 'package:superheros/business/candidate/candidate_cubit.dart';
import 'package:superheros/business/job_offer/job_offer_cubit.dart';
import 'package:superheros/business/partner/partner_cubit.dart';
import 'package:superheros/business/recruiter/recruiter_cubit.dart';
import 'package:superheros/business/team_leader/team_leader_cubit.dart';
import 'package:superheros/business/unit_manager/unit_manager_cubit.dart';
import 'package:superheros/core/app_theme.dart';
import 'package:superheros/on_generat_route_manager.dart';
import 'package:superheros/presentation/admin/recruiter/recruiter_screen.dart';
import 'package:superheros/presentation/admin/team_lead/team_leader_screen.dart';
import 'package:superheros/presentation/admin/unit_manager/unit_manager_screen.dart';
import 'package:superheros/route_manager.dart';

import 'firebase_options.dart';



/*
hassanashraf132001@gmail.com
*/
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MainRoute());
}

class MainRoute extends StatelessWidget {
  const MainRoute({super.key});

  String? checkUser(){
    if(FirebaseAuth.instance.currentUser?.emailVerified??false){
      return  FirebaseAuth.instance.currentUser?.photoURL;
    }
    return null;
  }
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ScreenUtilInit(
        designSize: const Size(440, 956),
        minTextAdapt: true,
        splitScreenMode: true,
        builder: (context, child) {
          return MultiBlocProvider(
            providers: [
              BlocProvider(create: (context)=>AuthCubit()),
              BlocProvider(create: (context)=>UnitManagerCubit(),child: UnitManagerScreen(),),
              BlocProvider(create: (context)=>TeamLeaderCubit(),child: TeamLeaderScreen(),),
              BlocProvider(create: (context)=>RecruiterCubit(),child: RecruiterScreen(),),
              BlocProvider(create: (context)=>PartnerCubit(),child: RecruiterScreen(),),
              BlocProvider(create: (context)=>JobOfferCubit(),child: RecruiterScreen(),),
              BlocProvider(create: (context)=>CandidateCubit(),child: RecruiterScreen(),),
            ],
            child: MaterialApp(
              debugShowCheckedModeBanner: false,
              initialRoute:checkUser()?? RouteManager.loginScreen,
              onGenerateRoute: OnGenerateRouteManager.onGenerate,
              theme: AppTheme.lightTheme,
            ),
          );
        },
      ),
    );
  }
}
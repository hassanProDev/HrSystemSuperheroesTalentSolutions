

import 'package:flutter/material.dart';
import 'package:superheros/presentation/admin/home/home_screen.dart';
import 'package:superheros/presentation/admin/on_hold/add_on_hold.dart';
import 'package:superheros/presentation/admin/on_hold/on_hold_details.dart';
import 'package:superheros/presentation/admin/on_hold/on_hold_screen.dart';
import 'package:superheros/presentation/admin/partners/add_description.dart';
import 'package:superheros/presentation/admin/partners/add_material.dart';
import 'package:superheros/presentation/admin/partners/add_offer.dart';
import 'package:superheros/presentation/admin/partners/add_partner.dart';
import 'package:superheros/presentation/admin/partners/offer_description_screen.dart';
import 'package:superheros/presentation/admin/partners/offer_details.dart';
import 'package:superheros/presentation/admin/partners/offer_material_screen.dart';
import 'package:superheros/presentation/admin/partners/partner_offer_screen.dart';
import 'package:superheros/presentation/admin/partners/partners_screen.dart';
import 'package:superheros/presentation/admin/recruiter/add_recruiter.dart';
import 'package:superheros/presentation/admin/recruiter/recruiter_details.dart';
import 'package:superheros/presentation/admin/recruiter/recruiter_screen.dart';
import 'package:superheros/presentation/admin/schedule/add_schedule.dart';
import 'package:superheros/presentation/admin/schedule/schedule_details.dart';
import 'package:superheros/presentation/admin/schedule/schedule_offer_details.dart';
import 'package:superheros/presentation/admin/schedule/schedule_partner_offer_screen.dart';
import 'package:superheros/presentation/admin/schedule/schedule_partners_screen.dart';
import 'package:superheros/presentation/admin/schedule/schedule_screen.dart';
import 'package:superheros/presentation/admin/team_lead/add_team_leader.dart';
import 'package:superheros/presentation/admin/team_lead/team_leader_details.dart';
import 'package:superheros/presentation/admin/team_lead/team_leader_screen.dart';
import 'package:superheros/presentation/admin/unit_manager/add_unit_manager.dart';
import 'package:superheros/presentation/admin/unit_manager/unit_manager_details.dart';
import 'package:superheros/presentation/admin/unit_manager/unit_manager_screen.dart';
import 'package:superheros/presentation/auth/login_screen.dart';
import 'package:superheros/presentation/auth/reset_password.dart';
import 'package:superheros/route_manager.dart';

class OnGenerateRouteManager {


  static Route onGenerate(RouteSettings setting){
    switch(setting.name){
      case RouteManager.adminHomeScreen:
        return MaterialPageRoute(builder: (context)=>HomeScreen());
      case RouteManager.unitManagerDetails:
        return MaterialPageRoute(builder: (context)=>UnitManagerDetails());
      case RouteManager.unitManagerScreen:
        return MaterialPageRoute(builder: (context)=>UnitManagerScreen());
      case RouteManager.addUnitManager:
        return MaterialPageRoute(builder: (context)=>AddUnitManager());
      case RouteManager.teamLeaderScreen:
        return MaterialPageRoute(builder: (context)=>TeamLeaderScreen());
      case RouteManager.teamLeaderDetails:
        return MaterialPageRoute(builder: (context)=>TeamLeaderDetails());
      case RouteManager.addTeamLeader:
        return MaterialPageRoute(builder: (context)=>AddTeamLeader());
      case RouteManager.recruiterScreen:
        return MaterialPageRoute(builder: (context)=>RecruiterScreen());
      case RouteManager.recruiterDetails:
        return MaterialPageRoute(builder: (context)=>RecruiterDetails());
      case RouteManager.addRecruiter:
        return MaterialPageRoute(builder: (context)=>AddRecruiter());
      case RouteManager.onHoldScreen:
        return MaterialPageRoute(builder: (context)=>OnHoldScreen());
      case RouteManager.onHoldDetails:
        return MaterialPageRoute(builder: (context)=>OnHoldDetails());
      case RouteManager.addOnHold:
        return MaterialPageRoute(builder: (context)=>AddOnHold());
      case RouteManager.partnerScreen:
        return MaterialPageRoute(builder: (context)=>PartnersScreen());
      case RouteManager.partnerOfferScreen:
        return MaterialPageRoute(builder: (context)=>PartnerOfferScreen());
      case RouteManager.offerDetails:
        return MaterialPageRoute(builder: (context)=>OfferDetails());
      case RouteManager.scheduleScreen:
        return MaterialPageRoute(builder: (context)=>ScheduleScreen());
      case RouteManager.addSchedule:
        return MaterialPageRoute(builder: (context)=>AddSchedule());
      case RouteManager.schedulePartner:
        return MaterialPageRoute(builder: (context)=>SchedulePartnersScreen());
      case RouteManager.scheduleOfferDetails:
        return MaterialPageRoute(builder: (context)=>ScheduleOfferDetails());
      case RouteManager.schedulePartnerOffer:
        return MaterialPageRoute(builder: (context)=>SchedulePartnerOfferScreen());
      case RouteManager.scheduleDetails:
        return MaterialPageRoute(builder: (context)=>ScheduleDetails());
      case RouteManager.offerDescriptionScreen:
        return MaterialPageRoute(builder: (context)=>OfferDescriptionScreen());
      case RouteManager.addPartner:
        return MaterialPageRoute(builder: (context)=>AddPartner());
      // case RouteManager.addMaterial:
      //   return MaterialPageRoute(builder: (context)=>AddMaterial());
      // case RouteManager.addDescription:
      //   return MaterialPageRoute(builder: (context)=>AddDescription());
      case RouteManager.addOffer:
        return MaterialPageRoute(builder: (context)=>AddOffer());
      case RouteManager.offerMaterialScreen:
        return MaterialPageRoute(builder: (context)=>OfferMaterialScreen());
      case RouteManager.loginScreen:
        return MaterialPageRoute(builder: (context)=>LoginScreen());
      case RouteManager.resetPasswordScreen:
        return MaterialPageRoute(builder: (context)=>ResetPassword());
      default:
        return MaterialPageRoute(builder: (context)=>Scaffold(
          appBar: AppBar(title: Text("data"),),
        ));
    }
  }
}




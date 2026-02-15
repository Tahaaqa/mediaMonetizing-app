import 'package:flutter/material.dart';
import '../../../Features/accountSetup/presentation/screen/SetupScreen.dart';
import '../../../Features/createLink/presentation/screen/createLInk.dart';
import '../../../Features/homeScreen/presentation/screen/Home.dart';
import '../../../Features/register&login/presentation/screens/login&register.dart';

class Routing {
  late Map<String, Widget Function(BuildContext)> AllRoutes;

  Routing() {
    AllRoutes = {
      '/login': (BuildContext) => loginregister(),
      '/setup-account': (BuildContext) => SetupScreen(),
      '/create-link': (BuildContext) => CreateLinkPage(),
      '/home': (BuildContext) => homePage(),

      //'/bankSetup' : (BuildContext) => Banksetupscreen(),
    };
  }
}
